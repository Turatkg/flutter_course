import 'package:flutter_course/core/theme/course_colors.dart';
import 'package:flutter_course/core/theme/course_theme.dart';
import 'package:material_ui/material_ui.dart';

import '../constants/quiz_colors.dart';

/// Жооп вариантынын учурдагы абалы (демейки, туура, ката, же 50/50 жардам менен өчүрүлгөн).
enum AnswerTileState {
  idle,
  correct,
  wrong,
  eliminated,
}

/// Тест бетиндеги 2x2 торчонун бир өлкө жооп баскычы.
class AnswerOptionTile extends StatelessWidget {
  final String countryName;
  final AnswerTileState state;
  final VoidCallback? onTap;

  const AnswerOptionTile({
    super.key,
    required this.countryName,
    required this.state,
    required this.onTap,
  });

  Color _backgroundColor() {
    switch (state) {
      case AnswerTileState.correct:
        return CountryQuizColors.optionCorrect;
      case AnswerTileState.wrong:
        return CountryQuizColors.optionWrong;
      case AnswerTileState.eliminated:
        return CountryQuizColors.optionDefault.withValues(alpha: 0.35);
      case AnswerTileState.idle:
        return CountryQuizColors.optionDefault;
    }
  }

  Color _textColor() {
    switch (state) {
      case AnswerTileState.correct:
      case AnswerTileState.wrong:
        return Colors.white;
      case AnswerTileState.eliminated:
        return CountryQuizColors.textMuted.withValues(alpha: 0.45);
      case AnswerTileState.idle:
        return CountryQuizColors.textDark;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDisabled = state == AnswerTileState.eliminated || onTap == null;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      decoration: BoxDecoration(
        color: _backgroundColor(),
        borderRadius: BorderRadius.circular(CourseRadius.md),
        border: Border.all(
          color: state == AnswerTileState.idle
              ? CourseColors.border
              : Colors.transparent,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(CourseRadius.md),
          onTap: isDisabled ? null : onTap,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Text(
                countryName,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: _textColor(),
                  decoration: state == AnswerTileState.eliminated
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
