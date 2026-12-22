import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../constants/quiz_colors.dart';
import '../models/continent_model.dart';
import '../models/quiz_question_model.dart';
import '../widgets/answer_option_tile.dart';

/// Тандалган континент боюнча сүрөттүү тест бети.
/// 3 ката кетирсе (3 жүрөк түгөнсө) тест кайра баштан башталат.
class CountryQuizScreen extends StatefulWidget {
  final ContinentModel continent;

  const CountryQuizScreen({super.key, required this.continent});

  @override
  State<CountryQuizScreen> createState() => _CountryQuizScreenState();
}

class _CountryQuizScreenState extends State<CountryQuizScreen> {
  static const int _maxMistakes = 3;
  static const int _initialHints = 3;

  final Random _random = Random();

  late List<QuizQuestionModel> _questions;
  late List<String> _currentOptions;

  int _currentIndex = 0;
  int _correctCount = 0;
  int _mistakes = 0;
  int _hintsLeft = _initialHints;

  /// Учурдагы суроодо колдонуучу тандаган жооп (null болсо али жооп бере элек).
  String? _selectedAnswer;

  /// 50/50 жардам аркылуу өчүрүлгөн туура эмес варианттар.
  final Set<String> _eliminatedOptions = {};

  /// Кийинки суроого өтүп жатканда кайра басылып кетпеши үчүн бөгөт.
  bool _isLocked = false;

  Timer? _nextQuestionTimer;

  @override
  void initState() {
    super.initState();
    _startNewQuiz();
  }

  @override
  void dispose() {
    _nextQuestionTimer?.cancel();
    super.dispose();
  }

  /// Тестти башынан баштайт: суроолорду аралаштырат, жүрөктөрдү жана упайды жаңылайт.
  void _startNewQuiz() {
    _nextQuestionTimer?.cancel();
    _questions = List<QuizQuestionModel>.from(widget.continent.questions)
      ..shuffle(_random);
    _currentIndex = 0;
    _correctCount = 0;
    _mistakes = 0;
    _hintsLeft = _initialHints;
    _selectedAnswer = null;
    _eliminatedOptions.clear();
    _isLocked = false;
    _currentOptions = _buildOptionsFor(_questions[_currentIndex]);
  }

  /// Учурдагы суроо үчүн 1 туура + 3 туура эмес өлкөдөн турган 4 вариант түзөт.
  List<String> _buildOptionsFor(QuizQuestionModel question) {
    final wrongCountries =
        widget.continent.questions
            .where((q) => q.correctCountry != question.correctCountry)
            .map((q) => q.correctCountry)
            .toList()
          ..shuffle(_random);

    final options = <String>[
      question.correctCountry,
      ...wrongCountries.take(3),
    ]..shuffle(_random);

    return options;
  }

  /// Жардам (лампочка): 2 туура эмес вариантты өчүрөт.
  void _useHint() {
    if (_isLocked || _hintsLeft <= 0 || _eliminatedOptions.isNotEmpty) return;

    final correct = _questions[_currentIndex].correctCountry;
    final wrongOptions =
        _currentOptions.where((option) => option != correct).toList()
          ..shuffle(_random);

    setState(() {
      _hintsLeft--;
      _eliminatedOptions.addAll(wrongOptions.take(2));
    });
  }

  /// Колдонуучу 4 варианттын бирин басканда иштейт.
  void _onAnswerSelected(String answer) {
    if (_isLocked) return;

    final currentQuestion = _questions[_currentIndex];
    final isCorrect = answer == currentQuestion.correctCountry;

    setState(() {
      _selectedAnswer = answer;
      _isLocked = true;
      if (isCorrect) {
        _correctCount++;
      } else {
        _mistakes++;
      }
    });

    // Жооптун түсүн (жашыл/кызыл) колдонуучу көрүп үлгүрүшү үчүн кыска тыныгуу
    _nextQuestionTimer = Timer(
      Duration(milliseconds: isCorrect ? 650 : 950),
      () {
        if (!mounted) return;

        // 3 ката кетирсе — оюнду кайра баштан баштоо терезесин көрсөтөбүз
        if (_mistakes >= _maxMistakes) {
          _showGameOverDialog();
          return;
        }

        // Эгер акыркы суроо болсо — жеңиш терезесин көрсөтөбүз
        if (_currentIndex + 1 >= _questions.length) {
          _showVictoryDialog();
          return;
        }

        // Кийинки суроого өтүү
        setState(() {
          _currentIndex++;
          _selectedAnswer = null;
          _eliminatedOptions.clear();
          _isLocked = false;
          _currentOptions = _buildOptionsFor(_questions[_currentIndex]);
        });
      },
    );
  }

  /// 3 ката кетирилгенде чыгуучу терезе — тестти кайра баштан баштайт.
  void _showGameOverDialog() {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    color: CountryQuizColors.heartRed.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.heart_broken_rounded,
                    color: CountryQuizColors.heartRed,
                    size: 36,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  '3 ката кетирдиңиз!',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: CountryQuizColors.textDark,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Сиз $_correctCount / ${_questions.length} суроого туура жооп бердиңиз.\nТестти кайра баштан баштайлы!',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    color: CountryQuizColors.textMuted,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(dialogContext);
                          Navigator.pop(context);
                        },
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          side: const BorderSide(color: Color(0xFFCBD5E1)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'Континенттер',
                          style: TextStyle(
                            color: CountryQuizColors.textDark,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(dialogContext);
                          setState(_startNewQuiz);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: CountryQuizColors.progressGreen,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'Кайра баштоо',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Бардык суроолорду 3 ката кетирбей бүтүргөндө чыгуучу жеңиш терезеси.
  void _showVictoryDialog() {
    final remainingHearts = _maxMistakes - _mistakes;

    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    color: CountryQuizColors.progressGreen.withValues(
                      alpha: 0.14,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.emoji_events_rounded,
                    color: CountryQuizColors.progressGreen,
                    size: 38,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Азаматсыз! ${widget.continent.name} бүттү',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: CountryQuizColors.textDark,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Туура жооптор: $_correctCount / ${_questions.length}\nКалган жүрөктөр: $remainingHearts / $_maxMistakes',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 15,
                    color: CountryQuizColors.textMuted,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(dialogContext);
                          Navigator.pop(context);
                        },
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          side: const BorderSide(color: Color(0xFFCBD5E1)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'Континенттер',
                          style: TextStyle(
                            color: CountryQuizColors.textDark,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(dialogContext);
                          setState(_startNewQuiz);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: CountryQuizColors.progressGreen,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'Кайра ойноо',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Ар бир варианттын түс абалын аныктайт.
  AnswerTileState _tileStateFor(String option) {
    final correct = _questions[_currentIndex].correctCountry;

    if (_selectedAnswer != null) {
      if (option == correct) return AnswerTileState.correct;
      if (option == _selectedAnswer) return AnswerTileState.wrong;
    }

    if (_eliminatedOptions.contains(option)) {
      return AnswerTileState.eliminated;
    }

    return AnswerTileState.idle;
  }

  @override
  Widget build(BuildContext context) {
    final question = _questions[_currentIndex];
    final remainingLives = _maxMistakes - _mistakes;
    final progress = (_currentIndex + 1) / _questions.length;

    return Scaffold(
      backgroundColor: CountryQuizColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Жогорку панель: Артка | Жардам (лампочка) | Суроо номери | 3 жүрөк | Меню
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back,
                      color: CountryQuizColors.textDark,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  // 50/50 жардам баскычы
                  InkWell(
                    onTap: _useHint,
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.06),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.lightbulb_outline_rounded,
                            color: CountryQuizColors.hintAmber,
                            size: 20,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '$_hintsLeft',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: CountryQuizColors.textDark,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            width: 20,
                            height: 20,
                            decoration: const BoxDecoration(
                              color: CountryQuizColors.hintPlusGreen,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.add,
                              size: 14,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(),
                  // Суроонун номери (мисалы: 1 / 10)
                  Text(
                    '${_currentIndex + 1} / ${_questions.length}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: CountryQuizColors.textDark,
                    ),
                  ),
                  const Spacer(),
                  // 3 жүрөк (3 катага чейин мүмкүнчүлүк)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(_maxMistakes, (index) {
                      final isAlive = index < remainingLives;
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 1.5),
                        child: Icon(
                          isAlive ? Icons.favorite : Icons.favorite_border,
                          color: isAlive
                              ? CountryQuizColors.heartRed
                              : CountryQuizColors.heartEmpty,
                          size: 24,
                        ),
                      );
                    }),
                  ),
                  PopupMenuButton<String>(
                    icon: const Icon(
                      Icons.more_vert,
                      color: CountryQuizColors.textDark,
                    ),
                    color: Colors.white,
                    onSelected: (value) {
                      if (value == 'restart') {
                        setState(_startNewQuiz);
                      }
                    },
                    itemBuilder: (_) => const [
                      PopupMenuItem(
                        value: 'restart',
                        child: Text(
                          'Кайра баштоо',
                          style: TextStyle(color: CountryQuizColors.textDark),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Жашыл прогресс тилкеси
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 5,
                  backgroundColor: CountryQuizColors.progressTrack,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    CountryQuizColors.progressGreen,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Борбор шаардын аталышы (мисалы: London)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                question.capital,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w500,
                  color: CountryQuizColors.textDark,
                ),
              ),
            ),

            const SizedBox(height: 14),

            // Борбор шаардын сүрөтү
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    question.imagePath,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      color: Colors.grey.shade300,
                      child: const Center(
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          size: 48,
                          color: CountryQuizColors.textMuted,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 14),

            // 4 өлкө варианты (2x2 торчо)
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
                child: Column(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            child: AnswerOptionTile(
                              countryName: _currentOptions[0],
                              state: _tileStateFor(_currentOptions[0]),
                              onTap: () =>
                                  _onAnswerSelected(_currentOptions[0]),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: AnswerOptionTile(
                              countryName: _currentOptions[1],
                              state: _tileStateFor(_currentOptions[1]),
                              onTap: () =>
                                  _onAnswerSelected(_currentOptions[1]),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            child: AnswerOptionTile(
                              countryName: _currentOptions[2],
                              state: _tileStateFor(_currentOptions[2]),
                              onTap: () =>
                                  _onAnswerSelected(_currentOptions[2]),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: AnswerOptionTile(
                              countryName: _currentOptions[3],
                              state: _tileStateFor(_currentOptions[3]),
                              onTap: () =>
                                  _onAnswerSelected(_currentOptions[3]),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
