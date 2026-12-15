import 'package:material_ui/material_ui.dart';

import '../constants/chat_colors.dart';
import '../models/user_profile_model.dart';
import '../services/auth_service.dart';
import '../services/chat_service.dart';
import 'chat_screen.dart';

/// Ватсап/Телеграм сыяктуу башкы чаттар тизмеси.
/// Кирген колдонуучу бул жерден башка катталган колдонуучуларды көрүп,
/// каалаган адамды басып жеке чатка кире алат.
class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  final _authService = AuthService();
  final _chatService = ChatService();
  final _searchController = TextEditingController();

  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    // Кирген колдонуучунун профили `profiles` таблицасында бар экенин камсыздайт
    _authService.ensureProfile();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _handleSignOut() async {
    await _authService.signOut();
    if (!mounted) return;
    Navigator.pop(context);
  }

  void _openChatWith(UserProfileModel user) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ChatScreen(peer: user)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final myEmail = _authService.currentUser?.email ?? '';

    return Scaffold(
      backgroundColor: ChatColors.chatBackground,
      appBar: AppBar(
        backgroundColor: ChatColors.registerButton,
        foregroundColor: Colors.white,
        elevation: 1,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.bolt_rounded, color: ChatColors.flashBolt, size: 22),
                SizedBox(width: 4),
                Text(
                  'Flash Chat',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
                ),
              ],
            ),
            if (myEmail.isNotEmpty)
              Text(
                myEmail,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.white.withValues(alpha: 0.8),
                ),
              ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Чыгуу',
            icon: const Icon(Icons.logout_rounded),
            onPressed: _handleSignOut,
          ),
        ],
      ),
      body: Column(
        children: [
          // Колдонуучуну аты же email аркылуу издөө тилкеси
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: TextField(
              controller: _searchController,
              style: const TextStyle(color: ChatColors.textDark),
              onChanged: (value) {
                setState(() => _searchQuery = value.trim().toLowerCase());
              },
              decoration: InputDecoration(
                hintText: 'Колдонуучу издөө...',
                hintStyle: const TextStyle(color: ChatColors.textMuted),
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: ChatColors.textMuted,
                ),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(
                          Icons.close_rounded,
                          color: ChatColors.textMuted,
                        ),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                      )
                    : null,
                filled: true,
                fillColor: ChatColors.chatBackground,
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Катталган колдонуучулардын реалдуу убакыттагы тизмеси
          Expanded(
            child: StreamBuilder<List<UserProfileModel>>(
              stream: _chatService.usersStream(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: ChatColors.registerButton,
                    ),
                  );
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        'Колдонуучуларды жүктөөдө ката кетти:\n${snapshot.error}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.redAccent),
                      ),
                    ),
                  );
                }

                final allUsers = snapshot.data ?? [];
                final filteredUsers = _searchQuery.isEmpty
                    ? allUsers
                    : allUsers.where((user) {
                        return user.displayName
                                .toLowerCase()
                                .contains(_searchQuery) ||
                            user.email.toLowerCase().contains(_searchQuery);
                      }).toList();

                if (allUsers.isEmpty) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(28),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.people_outline_rounded,
                            size: 64,
                            color: ChatColors.textMuted,
                          ),
                          SizedBox(height: 14),
                          Text(
                            'Азырынча башка колдонуучу жок',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              color: ChatColors.textDark,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Жазышууну сынап көрүү үчүн башка email менен дагы бир аккаунт каттаңыз.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              color: ChatColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                if (filteredUsers.isEmpty) {
                  return const Center(
                    child: Text(
                      'Мындай колдонуучу табылган жок.',
                      style: TextStyle(color: ChatColors.textMuted),
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  itemCount: filteredUsers.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final user = filteredUsers[index];
                    return _buildUserTile(user);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// Ар бир колдонуучунун карточкасы (аватар, аты, email, өтүү иконкасы).
  Widget _buildUserTile(UserProfileModel user) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _openChatWith(user),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: ChatColors.loginButton.withValues(alpha: 0.2),
                child: Text(
                  user.initials,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: ChatColors.registerButton,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.displayName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: ChatColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      user.email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        color: ChatColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chat_bubble_outline_rounded,
                color: ChatColors.registerButton,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
