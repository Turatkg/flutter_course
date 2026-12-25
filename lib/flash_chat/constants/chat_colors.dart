import 'package:flutter_course/core/theme/course_colors.dart';
import 'package:flutter_course/core/theme/course_theme.dart';
import 'package:material_ui/material_ui.dart';

class ChatColors {
  static const Color background = CourseColors.background;
  static const Color chatBackground = CourseColors.background;

  static const Color loginButton = CourseColors.primaryLight;
  static const Color registerButton = CourseColors.primary;
  static const Color flashBolt = CourseColors.warning;

  static const Color myBubble = CourseColors.primary;
  static const Color otherBubble = CourseColors.surface;
  static const Color textDark = CourseColors.textPrimary;
  static const Color textMuted = CourseColors.textMuted;
  static const Color inputBorder = CourseColors.border;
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
    fillColor: CourseColors.surface,
    contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(CourseRadius.md),
      borderSide: const BorderSide(color: CourseColors.border),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(CourseRadius.md),
      borderSide: const BorderSide(color: CourseColors.border),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(CourseRadius.md),
      borderSide: const BorderSide(color: CourseColors.primary, width: 1.8),
    ),
  );
}
