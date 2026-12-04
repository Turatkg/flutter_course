// Салмак (WEIGHT) жана Жаш (AGE) үчүн +/- эсептегич карточкасы.

import 'package:material_ui/material_ui.dart';

import '../constants/bmi_colors.dart';

class CounterCard extends StatelessWidget {
  final String label;
  final int value;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  const CounterCard({
    super.key,
    required this.label,
    required this.value,
    required this.onDecrement,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      decoration: BoxDecoration(
        color: BmiColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              letterSpacing: 1,
              color: BmiColors.textSecondary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '$value',
            style: const TextStyle(
              fontSize: 44,
              fontWeight: FontWeight.w800,
              color: BmiColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _RoundCounterButton(icon: Icons.remove, onPressed: onDecrement),
              const SizedBox(width: 14),
              _RoundCounterButton(icon: Icons.add, onPressed: onIncrement),
            ],
          ),
        ],
      ),
    );
  }
}

/// Карточканын ичиндеги тегерек "-" жана "+" баскычы
class _RoundCounterButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _RoundCounterButton({required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: BmiColors.counterButton,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: SizedBox(
          width: 46,
          height: 46,
          child: Icon(icon, color: BmiColors.textPrimary, size: 26),
        ),
      ),
    );
  }
}
