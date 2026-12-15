import 'package:material_ui/material_ui.dart';

class ChatColors {
  static const Color background = Colors.white;
  static const Color chatBackground = Color(0xFFF1F5F9);

  // Сүрөттөгү Login жана Register баскычтарынын түстөрү
  static const Color loginButton = Color(0xFF5BB2F0);
  static const Color registerButton = Color(0xFF2875C6);
  static const Color flashBolt = Color(0xFFFFA726);

  // Чаттагы билдирүүлөрдүн түстөрү
  static const Color myBubble = Color(0xFF2875C6);
  static const Color otherBubble = Colors.white;
  static const Color textDark = Color(0xFF0F172A);
  static const Color textMuted = Color(0xFF64748B);
  static const Color inputBorder = Color(0xFF5BB2F0);
}

InputDecoration chatTextFieldDecoration({
  required String hintText,
  required IconData prefixIcon,
  Widget? suffixIcon,
}) {
  return InputDecoration(
    hintText: hintText,
    hintStyle: const TextStyle(color: ChatColors.textMuted),
    prefixIcon: Icon(prefixIcon, color: ChatColors.registerButton),
    suffixIcon: suffixIcon,
    filled: true,
    fillColor: Colors.white,
    contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: const BorderSide(color: ChatColors.inputBorder, width: 1.2),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: const BorderSide(color: ChatColors.inputBorder, width: 1.2),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: const BorderSide(color: ChatColors.registerButton, width: 2),
    ),
  );
}
