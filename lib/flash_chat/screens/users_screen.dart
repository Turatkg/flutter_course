import 'package:flutter_course/core/theme/course_colors.dart';
import 'package:flutter_course/core/theme/course_theme.dart';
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

  /// Колдонуучулар агымын `initState()` ичинде 1 жолу түзөбүз (издөөдө кайра туташпашы үчүн).
  late final Stream<List<UserProfileModel>> _usersStream;

  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    // Кирген колдонуучунун профили `profiles` таблицасында бар экенин камсыздайт
    _authService.ensureProfile();
    _usersStream = _chatService.usersStream();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Чыгуудан мурун колдонуучудан тастыктоо сурайт.
  Future<void> _handleSignOut() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: Colors.redAccent.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.logout_rounded,
                    color: Colors.redAccent,
                    size: 32,
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Аккаунттан чыгуу',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: ChatColors.textDark,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Чын эле Flash Chat аккаунтуңуздан чыккыңыз келеби?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: ChatColors.textMuted,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(dialogContext, false),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          side: const BorderSide(color: Color(0xFFCBD5E1)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'Жок, калуу',
                          style: TextStyle(
                            color: ChatColors.textDark,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(dialogContext, true),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.redAccent,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'Ооба, чыгуу',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );

    if (confirmed != true) return;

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
      appBar: AppBar(
        centerTitle: false,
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
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                    color: CourseColors.textPrimary,
                  ),
                ),
              ],
            ),
            if (myEmail.isNotEmpty)
              Text(
                myEmail,
                style: const TextStyle(
                  fontSize: 11,
                  color: CourseColors.textMuted,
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
              stream: _usersStream,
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
      color: CourseColors.surface,
      borderRadius: BorderRadius.circular(CourseRadius.lg),
      child: InkWell(
        borderRadius: BorderRadius.circular(CourseRadius.lg),
        onTap: () => _openChatWith(user),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            border: Border.all(color: CourseColors.border),
            borderRadius: BorderRadius.circular(CourseRadius.lg),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: CourseColors.primarySoft,
                child: Text(
                  user.initials,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: CourseColors.primary,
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
