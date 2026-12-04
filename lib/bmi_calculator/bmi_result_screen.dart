// 2-бет: Ден соолук индексинин (BMI) жыйынтык экраны.

import 'package:material_ui/material_ui.dart';

import 'constants/bmi_colors.dart';
import 'models/bmi_calculator.dart';
import 'widgets/bottom_button.dart';

class BmiResultScreen extends StatelessWidget {
  final BmiResult result;

  const BmiResultScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BmiColors.background,
      appBar: AppBar(
        backgroundColor: BmiColors.background,
        foregroundColor: BmiColors.textPrimary,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        elevation: 0,
        title: const Text(
          'Ден соолук индекси (BMI)',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Жыйынтык',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: BmiColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 32,
                ),
                decoration: BoxDecoration(
                  color: BmiColors.cardBackground,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      result.status,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w600,
                        color: result.statusColor,
                      ),
                    ),
                    Text(
                      result.formattedBmi,
                      style: const TextStyle(
                        fontSize: 80,
                        fontWeight: FontWeight.w800,
                        color: BmiColors.textPrimary,
                      ),
                    ),
                    Text(
                      result.advice,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18,
                        height: 1.4,
                        color: BmiColors.textPrimary,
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
        title: 'Кайра эсепте',
        onTap: () => Navigator.pop(context),
      ),
    );
  }
}
