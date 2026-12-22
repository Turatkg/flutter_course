import 'quiz_question_model.dart';

/// Башкы беттеги бир континенттин модели (мисалы: Europe, Africa).
class ContinentModel {
  final String id;
  final String name;
  final String imagePath;
  final List<QuizQuestionModel> questions;

  const ContinentModel({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.questions,
  });

  /// Бул континентте азырынча тест суроолору барбы же жокпу.
  bool get hasQuestions => questions.isNotEmpty;
}
