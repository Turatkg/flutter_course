// Жыныс тандоо карточкасы (MALE / FEMALE).
// MALE жана FEMALE карточкаларынын дизайны бирдей болгондуктан,
// кодду кайталабаш үчүн (DRY принциби) өзүнчө виджет кылып бөлүп алдык.

// Flutter'дин даяр UI виджеттерин (Column, Icon, Text ж.б.) колдонуу үчүн импорт
import 'package:material_ui/material_ui.dart';

// Колдонмонун түстөрү сакталган файлды кошуу
import '../constants/bmi_colors.dart';

// StatelessWidget — өзүнүн ички абалын (state) өзгөртпөгөн виджет.
// Бардык керектүү маалыматты сырттан (BmiScreen'ден) параметр катары алат.
class GenderCard extends StatelessWidget {
  // Карточканын ичинде көрсөтүлүүчү иконка (мисалы: Icons.male же Icons.female)
  final IconData icon;

  // Иконканын астындагы жазуу (мисалы: 'MALE' же 'FEMALE')
  final String label;

  // Бул карточка азыр тандалганбы же жокпу (true — тандалган, false — тандалган эмес)
  final bool isSelected;

  // Карточка басылганда иштей турган функция (callback)
  final VoidCallback onTap;

  // Конструктор: GenderCard түзүлгөндө жогорудагы 4 параметрдин баары милдеттүү (required) берилет
  const GenderCard({
    super.key,
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  // build методу — виджеттин экранда кандай көрүнөрүн чийип берет
  @override
  Widget build(BuildContext context) {
    // GestureDetector — карточкага манжа тийгенин (басылганын) сезет
    return GestureDetector(
      // Колдонуучу басканда сырттан келген onTap функциясын чакырат
      onTap: onTap,
      // AnimatedContainer — кадимки Container сыяктуу, бирок түсү же жээги өзгөргөндө
      // кескин эмес, жумшак анимация менен өтөт
      child: AnimatedContainer(
        // Анимациянын узактыгы (180 миллисекунд — көзгө жагымдуу тез өтүү)
        duration: const Duration(milliseconds: 180),
        // Карточканын сырткы көрүнүшү: фону, бурчтары жана жээги
        decoration: BoxDecoration(
          // Тернардык оператор (? :):
          // эгер isSelected == true болсо активдүү фонду, болбосо кадимки фонду берет
          color: isSelected
              ? BmiColors.activeCardBackground
              : BmiColors.cardBackground,
          // Карточканын 4 бурчун 12 пикселге тегеректөө
          borderRadius: BorderRadius.circular(12),
          // Карточканын сырткы жээги (рамкасы)
          border: Border.all(
            // Тандалганда кызгылт жээк көрүнөт, тандалбаганда тунук (көрүнбөйт)
            color: isSelected ? BmiColors.activeCardBorder : Colors.transparent,
            // Жээктин калыңдыгы
            width: 1.8,
          ),
        ),
        // Column — ичиндеги элементтерди (иконка менен текстти) вертикалдуу тизет
        child: Column(
          // Элементтерди вертикалдуу боюнча так ортосуна жайгаштырат
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Жынысты билдирген чоң иконка
            Icon(
              icon,
              size: 76, // Иконканын өлчөмү
              // Тандалганда ачык ак түстө, тандалбаганда бозомук түстө болот
              color: isSelected
                  ? BmiColors.textPrimary
                  : BmiColors.textSecondary,
            ),
            // Иконка менен жазуунун ортосундагы 10 пикселдик боштук
            const SizedBox(height: 10),
            // Жыныстын аталышы ('MALE' же 'FEMALE')
            Text(
              label,
              style: TextStyle(
                fontSize: 18, // Тексттин өлчөмү
                fontWeight: FontWeight.w500, // Орточо калыңдык
                letterSpacing: 1, // Тамгалардын ортосундагы аралык
                // Тандалганда ак, тандалбаганда бозомук түс
                color: isSelected
                    ? BmiColors.textPrimary
                    : BmiColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
