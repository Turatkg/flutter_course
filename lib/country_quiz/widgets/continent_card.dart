import 'package:material_ui/material_ui.dart';

import '../constants/quiz_colors.dart';
import '../models/continent_model.dart';

/// Башкы беттеги бир континенттин карточкасы (аталышы + карта сүрөтү).
class ContinentCard extends StatelessWidget {
  final ContinentModel continent;
  final VoidCallback onTap;

  const ContinentCard({
    super.key,
    required this.continent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isReady = continent.hasQuestions;

    return Material(
      color: CountryQuizColors.surface,
      borderRadius: BorderRadius.circular(14),
      elevation: 1.5,
      shadowColor: Colors.black.withValues(alpha: 0.12),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Континенттин аталышы жазылган жогорку тилке
              Container(
                color: CountryQuizColors.cardHeader,
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                child: Text(
                  continent.name,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: CountryQuizColors.textDark,
                  ),
                ),
              ),
              // Континенттин карта сүрөтү + даяр экенин көрсөткөн белги
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Opacity(
                        opacity: isReady ? 1.0 : 0.45,
                        child: Image.asset(
                          continent.imagePath,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 6,
                      bottom: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: isReady
                              ? CountryQuizColors.progressGreen
                              : CountryQuizColors.textMuted,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          isReady
                              ? '${continent.questions.length} суроо'
                              : 'Жакында',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
