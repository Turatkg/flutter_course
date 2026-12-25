import 'package:flutter_course/core/theme/course_colors.dart';
import 'package:flutter_course/core/theme/course_theme.dart';
import 'package:flutter_course/counter_app/second_page.dart';
import 'package:material_ui/material_ui.dart';

// StatefulWidget - абалы (ичиндеги маалыматтары, сандары) өзгөрүп туруучу экрандар үчүн колдонулат.
class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  // Эсептегичтин баштапкы мааниси. Биз көргөн 0 саны дал ушул өзгөрмөдөн келип чыгат.
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Тапшырма 1'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // "Сан: 0" контейнери басылганда кийинки экинчи бетке (SecondPage) өтөт
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SecondPage(count: count),
                    ),
                  );
                },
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
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  // 1) Санды 1ге азайтуучу минус баскычы (-)
                  SizedBox(
                    width: 76,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          count--;
                        });
                      },
                      child: const Text('-', style: TextStyle(fontSize: 24)),
                    ),
                  ),
                  const SizedBox(width: 30),
                  // 2) Санды 1ге көбөйтүүчү плюс баскычы (+)
                  SizedBox(
                    width: 76,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          count++;
                        });
                      },
                      child: const Text('+', style: TextStyle(fontSize: 24)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
