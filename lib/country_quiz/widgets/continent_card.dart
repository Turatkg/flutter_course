import 'package:flutter_course/core/theme/course_colors.dart';
import 'package:flutter_course/core/theme/course_theme.dart';
import 'package:material_ui/material_ui.dart';

import '../constants/quiz_colors.dart';
import '../models/continent_model.dart';

class ContinentCard extends StatelessWidget {
  final ContinentModel continent;
  final VoidCallback onTap;

  const ContinentCard({
    super.key,
    required this.continent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isReady = continent.hasQuestions;

    return Material(
      color: CountryQuizColors.surface,
      borderRadius: BorderRadius.circular(CourseRadius.lg),
      child: InkWell(
        borderRadius: BorderRadius.circular(CourseRadius.lg),
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: CourseColors.border),
            borderRadius: BorderRadius.circular(CourseRadius.lg),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(CourseRadius.lg - 1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  color: CountryQuizColors.cardHeader,
                  padding: const EdgeInsets.symmetric(
                    vertical: 9,
                    horizontal: 8,
                  ),
                  child: Text(
                    continent.name,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: CountryQuizColors.textDark,
                    ),
                  ),
                ),
                Expanded(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Opacity(
                          opacity: isReady ? 1.0 : 0.45,
                          child: Image.asset(
                            continent.imagePath,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      Positioned(
                        right: 6,
                        bottom: 6,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: isReady
                                ? CountryQuizColors.progressGreen
                                : CountryQuizColors.textMuted,
                            borderRadius: BorderRadius.circular(
                              CourseRadius.pill,
                            ),
                          ),
                          child: Text(
                            isReady
                                ? '${continent.questions.length} суроо'
                                : 'Жакында',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
