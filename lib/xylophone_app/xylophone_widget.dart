import 'package:flutter_course/core/theme/course_theme.dart';
import 'package:material_ui/material_ui.dart';

class XylophoneWidget extends StatelessWidget {
  final Color color;
  final String? label;
  final VoidCallback onTap;

  const XylophoneWidget({
    super.key,
    required this.color,
    required this.onTap,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Material(
          color: color,
          borderRadius: BorderRadius.circular(CourseRadius.lg),
          child: InkWell(
            borderRadius: BorderRadius.circular(CourseRadius.lg),
            onTap: onTap,
            splashColor: Colors.white30,
            highlightColor: Colors.white12,
            child: Center(
              child: label != null
                  ? Text(
                      label!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.5,
                      ),
                    )
                  : const SizedBox.expand(),
            ),
          ),
        ),
      ),
    );
  }
}
