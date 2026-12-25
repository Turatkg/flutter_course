import 'package:flutter_course/core/theme/course_colors.dart';
import 'package:flutter_course/core/theme/course_theme.dart';
import 'package:material_ui/material_ui.dart';

class SecondPage extends StatelessWidget {
  // Биринчи экрандан (CounterScreen) жөнөтүлгөн санды кабыл алуучу өзгөрмө
  final int count;

  const SecondPage({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Тапшырма 2'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 20.0),
            decoration: CourseDecorations.card(elevated: true),
            child: Text(
              'Сан: $count',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: CourseColors.textPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
