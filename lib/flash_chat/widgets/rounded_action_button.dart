import 'package:flutter_course/core/theme/course_theme.dart';
import 'package:material_ui/material_ui.dart';

class RoundedActionButton extends StatelessWidget {
  final String title;
  final Color color;
  final VoidCallback? onPressed;
  final bool isLoading;

  const RoundedActionButton({
    super.key,
    required this.title,
    required this.color,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(CourseRadius.md),
        child: InkWell(
          borderRadius: BorderRadius.circular(CourseRadius.md),
          onTap: isLoading ? null : onPressed,
          child: SizedBox(
            height: 52,
            width: double.infinity,
            child: Center(
              child: isLoading
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: Colors.white,
                      ),
                    )
                  : Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.3,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
