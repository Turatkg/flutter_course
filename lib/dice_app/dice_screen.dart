import 'dart:math';

import 'package:flutter_course/core/theme/course_colors.dart';
import 'package:flutter_course/core/theme/course_theme.dart';
import 'package:flutter_course/dice_app/dice_widget.dart';
import 'package:material_ui/material_ui.dart';

class DiceScreen extends StatefulWidget {
  const DiceScreen({super.key});

  @override
  State<StatefulWidget> createState() => _DiceScreenState();
}

class _DiceScreenState extends State<DiceScreen> {
  int rightDice = 1;
  int leftDice = 2;

  void kubiktiYrgyt() {
    setState(() {
      leftDice = Random().nextInt(6) + 1;
      rightDice = Random().nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final total = leftDice + rightDice;

    return Scaffold(
      appBar: AppBar(title: const Text('Dice App')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: CourseColors.primarySoft,
                  borderRadius: BorderRadius.circular(CourseRadius.pill),
                  border: Border.all(color: CourseColors.primaryBorder),
                ),
                child: Text(
                  'Жалпы сумма: $total',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: CourseColors.primaryDark,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 28,
                ),
                decoration: CourseDecorations.heroCard(),
                child: Row(
                  children: [
                    DiceWidget(diceNumber: leftDice, onTap: kubiktiYrgyt),
                    const SizedBox(width: 12),
                    DiceWidget(diceNumber: rightDice, onTap: kubiktiYrgyt),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: kubiktiYrgyt,
                  icon: const Icon(Icons.casino_outlined),
                  label: const Text('Кубик ыргытуу'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
