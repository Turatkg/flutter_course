/// Бир борбор шаар боюнча суроонун модели.
class QuizQuestionModel {
  /// Борбор шаардын аталышы (мисалы: "London").
  final String capital;

  /// Туура өлкөнүн аталышы (мисалы: "United Kingdom").
  final String correctCountry;

  /// Борбор шаардын assets ичиндеги сүрөтүнүн жолу.
  final String imagePath;

  const QuizQuestionModel({
    required this.capital,
    required this.correctCountry,
    required this.imagePath,
  });
}
