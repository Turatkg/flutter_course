import 'package:flutter_course/core/theme/course_colors.dart';
import 'package:flutter_course/core/theme/course_theme.dart';
import 'package:flutter_course/quiz_app/quiz_button.dart';
import 'package:material_ui/material_ui.dart';

import 'quiz_data.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int questionIndex = 0;
  int correctAnswersCount = 0;
  List<Widget> scoreKeeper = [];

  void checkAnswer(bool userPickedAnswer) {
    final bool correctAnswer = quizQuestions[questionIndex].answer;
    final bool isCorrect = (userPickedAnswer == correctAnswer);

    setState(() {
      if (isCorrect) {
        correctAnswersCount++;
        scoreKeeper.add(
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 3),
            child: Icon(
              Icons.check_circle_rounded,
              color: CourseColors.success,
              size: 22,
            ),
          ),
        );
      } else {
        scoreKeeper.add(
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 3),
            child: Icon(
              Icons.cancel_rounded,
              color: CourseColors.error,
              size: 22,
            ),
          ),
        );
      }
      if (questionIndex < quizQuestions.length - 1) {
        questionIndex++;
      }
    });

    if (scoreKeeper.length == quizQuestions.length) {
      Future.delayed(const Duration(milliseconds: 250), () {
        if (mounted) {
          showResultDialog();
        }
      });
    }
  }

  void showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            'Тест аягына чыкты',
            textAlign: TextAlign.center,
          ),
          content: Text(
            'Сиздин жыйынтык: $correctAnswersCount / ${quizQuestions.length}\n\n'
            '${correctAnswersCount >= (quizQuestions.length / 2) ? "Азаматсыз, эң жакшы көрсөткүч!" : "Жакшы, дагы бир жолу аракет кылып көрүңүз"}',
            textAlign: TextAlign.center,
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  questionIndex = 0;
                  correctAnswersCount = 0;
                  scoreKeeper.clear();
                });
              },
              child: const Text('Кайра баштоо'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final progress = (questionIndex + 1) / quizQuestions.length;

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz App')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: CourseColors.primarySoft,
                      borderRadius: BorderRadius.circular(CourseRadius.pill),
                      border: Border.all(color: CourseColors.primaryBorder),
                    ),
                    child: Text(
                      'Суроо ${questionIndex + 1} / ${quizQuestions.length}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: CourseColors.primaryDark,
                      ),
                    ),
                  ),
                  Text(
                    'Туура: $correctAnswersCount',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: CourseColors.textMuted,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(CourseRadius.pill),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 6,
                  backgroundColor: CourseColors.surfaceVariant,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    CourseColors.primary,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: CourseDecorations.card(elevated: true),
                  child: Center(
                    child: Text(
                      quizQuestions[questionIndex].questionText,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: CourseColors.textPrimary,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        height: 1.35,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              QuizButton(
                text: 'Туура',
                color: CourseColors.success,
                onPressed: () => checkAnswer(true),
              ),
              const SizedBox(height: 12),
              QuizButton(
                text: 'Ката',
                color: CourseColors.error,
                onPressed: () => checkAnswer(false),
              ),
              const SizedBox(height: 16),
              Container(
                height: 44,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: CourseDecorations.card(
                  color: CourseColors.surface,
                  radius: CourseRadius.md,
                ),
                alignment: Alignment.centerLeft,
                child: scoreKeeper.isEmpty
                    ? const Text(
                        'Жооптордун жыйынтыгы ушул жерде көрүнөт',
                        style: TextStyle(
                          fontSize: 13,
                          color: CourseColors.textHint,
                        ),
                      )
                    : SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(children: scoreKeeper),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
