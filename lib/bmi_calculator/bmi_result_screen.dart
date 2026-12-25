import 'package:flutter_course/core/theme/course_colors.dart';
import 'package:flutter_course/core/theme/course_theme.dart';
import 'package:material_ui/material_ui.dart';

import 'models/bmi_calculator.dart';
import 'widgets/bottom_button.dart';

class BmiResultScreen extends StatelessWidget {
  final BmiResult result;

  const BmiResultScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BMI Жыйынтык')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Сиздин жыйынтык',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: CourseColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 32,
                ),
                decoration: CourseDecorations.card(elevated: true),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: result.statusColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(CourseRadius.pill),
                      ),
                      child: Text(
                        result.status,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: result.statusColor,
                        ),
                      ),
                    ),
                    Text(
                      result.formattedBmi,
                      style: const TextStyle(
                        fontSize: 76,
                        fontWeight: FontWeight.w800,
                        color: CourseColors.textPrimary,
                      ),
                    ),
                    Text(
                      result.advice,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        height: 1.5,
                        color: CourseColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomButton(
        title: 'КАЙРА ЭСЕПТӨӨ',
        onTap: () => Navigator.pop(context),
      ),
    );
  }
}
