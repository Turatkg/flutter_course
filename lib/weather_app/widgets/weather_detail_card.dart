// Аба ырайынын деталдуу маалыматтарынын карточкасын жасайбыз.
// Эмне үчүн өзүнчө виджет кылып жатабыз. Себеби бул жерде 3 карточка окшош эле, бир аз гана маалыматтары башкача, окшош карточкаларды кайталап жаза бербеш үчүн, виджет жасап алабыз.
// DRY принцибине ылайык, кайталап код жазбаш үчүн, виджет жасалат.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_course/weather_app/constants/app_colors.dart';

class WeatherDetailCard extends StatelessWidget {
  final IconData? icon; // Резервдик иконка (эгер сүрөт берилбесе)
  final Color? iconColor; // Иконканын өңү
  final String? assetPath; // Ассетстеги даяр иконканын дареги (мисалы: umbrella.png)
  // final Color iconBgColor; // Иконканын аркасынын өңү.
  final String title; // Аталышы
  final String value; // Мааниси ("3см")

  const WeatherDetailCard({
    super.key,
    this.icon,
    this.iconColor,
    this.assetPath,
    // required this.iconBgColor,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    // margin - сырткы боштук, же аралык. padding - бул ички боштук же аралык.
    return Container(
      // margin - карточкалардын ортосундагы сырткы аралык
      margin: const EdgeInsets.symmetric(vertical: 5),
      // padding - карточкалардын ичиндеги маалыматтардын боштук аралыгы.
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),

      decoration:
          // бул карточканын стили (фону, четин тегеректөө, жээгиндеги сызыктары)
          BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.cardBorder, width: 1.2),
          ),
      child: Row(
        children: [
          // Биринчи контейнер - ак фондогу ассет иконка (же резервдик Icon)
          Container(
            width: 45,
            height: 45,
            decoration: const BoxDecoration(
              color: Color(0xffffffff),
              shape: BoxShape.circle,
            ),
            child: assetPath != null
                ? Padding(
                    padding: const EdgeInsets.all(9),
                    child: Image.asset(assetPath!, fit: BoxFit.contain),
                  )
                : Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(width: 16),
          // Карточканын аталышын. (Rainfall, Wind)
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textDark,
            ),
          ),
          // Spacer() - бул виджет калган бардык боштукту ээлеп, кийинки нерсени эң аягына түртүп салат.
          const Spacer(),

          // Карточкадагы аба ырайынын деталынын маанисин жасайбыз.
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }
}
