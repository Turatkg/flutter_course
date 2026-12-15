import 'package:material_ui/material_ui.dart';

import '../constants/chat_colors.dart';
import '../services/auth_service.dart';
import '../widgets/animated_flash_title.dart';
import '../widgets/rounded_action_button.dart';
import 'login_screen.dart';
import 'register_screen.dart';
import 'users_screen.dart';

class FlashChatWelcomeScreen extends StatefulWidget {
  const FlashChatWelcomeScreen({super.key});

  @override
  State<FlashChatWelcomeScreen> createState() => _FlashChatWelcomeScreenState();
}

class _FlashChatWelcomeScreenState extends State<FlashChatWelcomeScreen> {
  final AuthService _authService = AuthService();

  void _openLogin() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    ).then((_) {
      if (mounted) setState(() {});
    });
  }

  void _openRegister() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const RegisterScreen()),
    ).then((_) {
      if (mounted) setState(() {});
    });
  }

  void _openUsers() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const UsersScreen()),
    ).then((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = _authService.currentUser;

    return Scaffold(
      backgroundColor: ChatColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: ChatColors.textDark),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Center(child: AnimatedFlashTitle()),
              const SizedBox(height: 44),
              RoundedActionButton(
                title: 'Login',
                color: ChatColors.loginButton,
                onPressed: _openLogin,
              ),
              RoundedActionButton(
                title: 'Register',
                color: ChatColors.registerButton,
                onPressed: _openRegister,
              ),
              if (currentUser != null) ...[
                const SizedBox(height: 16),
                TextButton.icon(
                  onPressed: _openUsers,
                  icon: const Icon(
                    Icons.chat_rounded,
                    color: ChatColors.registerButton,
                  ),
                  label: Text(
                    'Чатты улантуу (${currentUser.email ?? ""})',
                    style: const TextStyle(
                      color: ChatColors.registerButton,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
