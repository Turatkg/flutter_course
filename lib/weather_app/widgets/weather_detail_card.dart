import 'package:flutter_course/core/theme/course_colors.dart';
import 'package:flutter_course/core/theme/course_theme.dart';
import 'package:material_ui/material_ui.dart';

class WeatherDetailCard extends StatelessWidget {
  final IconData? icon;
  final Color? iconColor;
  final String? assetPath;
  final String title;
  final String value;

  const WeatherDetailCard({
    super.key,
    this.icon,
    this.iconColor,
    this.assetPath,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: CourseDecorations.card(),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: CourseColors.primarySoft,
              borderRadius: BorderRadius.circular(12),
            ),
            child: assetPath != null
                ? Padding(
                    padding: const EdgeInsets.all(8),
                    child: Image.asset(assetPath!, fit: BoxFit.contain),
                  )
                : Icon(
                    icon,
                    color: iconColor ?? CourseColors.primary,
                    size: 22,
                  ),
          ),
          const SizedBox(width: 14),
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: CourseColors.textPrimary,
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: CourseColors.primaryDark,
            ),
          ),
        ],
      ),
    );
  }
}
