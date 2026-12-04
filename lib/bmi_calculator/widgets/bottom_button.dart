// Төмөнкү чоң кызгылт баскыч (CALCULATE / Кайра эсепте).

import 'package:material_ui/material_ui.dart';

import '../constants/bmi_colors.dart';

class BottomButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const BottomButton({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: BmiColors.accentPink,
      child: InkWell(
        onTap: onTap,
        child: SafeArea(
          top: false,
          child: SizedBox(
            width: double.infinity,
            height: 64,
            child: Center(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                  color: BmiColors.textPrimary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
