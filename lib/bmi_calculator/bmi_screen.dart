import 'package:material_ui/material_ui.dart';

import 'bmi_result_screen.dart';
import 'models/bmi_calculator.dart';
import 'widgets/bottom_button.dart';
import 'widgets/counter_card.dart';
import 'widgets/gender_card.dart';
import 'widgets/height_card.dart';

class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});

  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  Gender selectedGender = Gender.male;
  int height = 180;
  int weight = 60;
  int age = 28;

  void _calculateAndNavigate() {
    final calculator = BmiCalculator(heightCm: height, weightKg: weight);
    final result = calculator.calculate();

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => BmiResultScreen(result: result)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BMI Calculator')),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
        child: Column(
          children: [
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: GenderCard(
                      icon: Icons.male,
                      label: 'MALE',
                      isSelected: selectedGender == Gender.male,
                      onTap: () => setState(() => selectedGender = Gender.male),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GenderCard(
                      icon: Icons.female,
                      label: 'FEMALE',
                      isSelected: selectedGender == Gender.female,
                      onTap: () =>
                          setState(() => selectedGender = Gender.female),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: HeightCard(
                height: height,
                onChanged: (newValue) {
                  setState(() => height = newValue.round());
                },
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: CounterCard(
                      label: 'WEIGHT',
                      value: weight,
                      onDecrement: () {
                        if (weight > 10) {
                          setState(() => weight--);
                        }
                      },
                      onIncrement: () {
                        if (weight < 300) {
                          setState(() => weight++);
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CounterCard(
                      label: 'AGE',
                      value: age,
                      onDecrement: () {
                        if (age > 1) {
                          setState(() => age--);
                        }
                      },
                      onIncrement: () {
                        if (age < 120) {
                          setState(() => age++);
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomButton(
        title: 'ЭСЕПТӨӨ',
        onTap: _calculateAndNavigate,
      ),
    );
  }
}
