import 'package:material_ui/material_ui.dart';
import 'package:flutter_course/weather_app/models/weather_model.dart';

import '../constants/app_colors.dart';

class HourlyForecastWidget extends StatelessWidget {
  final List<HourlyForecast> hourlyList;

  const HourlyForecastWidget({super.key, required this.hourlyList});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Үстүнкү бөлүм: Today, Tomorrow жана Next 7 Days >
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: Row(
            children: [
              const Text(
                'Today',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(width: 22),
              Text(
                'Tomorrow',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textDark.withValues(alpha: 0.7),
                ),
              ),
              const Spacer(),
              Row(
                children: [
                  Text(
                    'Next 7 Days',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textDark.withValues(alpha: 0.75),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 12,
                    color: AppColors.textDark.withValues(alpha: 0.6),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),

        // Скриншоттогудай бүтүндөй туурасынан кеткен ичке сызык жана "Today" астындагы активдүү индикатор
        Stack(
          alignment: Alignment.centerLeft,
          children: [
            // Туурасынан кеткен ичке бөлүүчү сызык
            Container(
              width: double.infinity,
              height: 1,
              color: AppColors.textDark.withValues(alpha: 0.25),
            ),
            // "Today" сөзүнүн астындагы коюу тегеректелген сызыкча (индикатор)
            Padding(
              padding: const EdgeInsets.only(left: 14),
              child: Container(
                width: 18,
                height: 4.5,
                decoration: BoxDecoration(
                  color: AppColors.textDark,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Горизонталдуу скролл бөлүгү — сааттык карточкалар тизмеси
        SingleChildScrollView(
          // Өйдө-ылдый эмес, оңго жана солго скролл кылуу үчүн
          scrollDirection: Axis.horizontal,
          // Карточкалар экрандын четинен ашып, эркин жылган көрүнүш бериши үчүн
          clipBehavior: Clip.none,
          // Скролл кылганда жумшак жылуусу үчүн
          physics: const BouncingScrollPhysics(),
          child: Row(
            // hourlyList ичиндеги ар бир элементти карточкага айландырып чыгарабыз
            children: hourlyList.map((item) {
              return _buildHourlyCard(item);
            }).toList(),
          ),
        ),
      ],
    );
  }

  // Ар бир сааттык аба ырайы үчүн скриншоттогудай сүйрү (pill) карточка
  Widget _buildHourlyCard(HourlyForecast item) {
    return Container(
      width: 62,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
      decoration: BoxDecoration(
        color: item.isCurrent
            ? Colors.white.withValues(alpha: 0.92)
            : Colors.white.withValues(alpha: 0.30),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(
          color: item.isCurrent
              ? Colors.white
              : Colors.white.withValues(alpha: 0.35),
          width: item.isCurrent ? 1.2 : 1.0,
        ),
        boxShadow: item.isCurrent
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ]
            : null,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Убакыт (мисалы: "now", "13:00", "14:00")
          Text(
            item.time,
            style: TextStyle(
              fontSize: 13,
              fontWeight: item.isCurrent ? FontWeight.w600 : FontWeight.w400,
              color: item.isCurrent
                  ? AppColors.textDark
                  : AppColors.textDark.withValues(alpha: 0.55),
            ),
          ),
          const SizedBox(height: 8),

          // Ассетстеги аба ырайынын иконкасы
          _getWeatherIcon(item.weatherType),

          const SizedBox(height: 8),

          // Сааттык температура
          Text(
            '${item.temperature}°',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }

  // Аба ырайынын түрүнө жараша assets/weather_app/ папкасындагы иконканы тандап берет
  Widget _getWeatherIcon(String type) {
    String assetPath;

    switch (type) {
      case 'cloud_sun':
        assetPath = 'assets/weather_app/cloud_sun.png';
        break;
      case 'sun':
        assetPath = 'assets/weather_app/sun.png';
        break;
      case 'rain':
        assetPath = 'assets/weather_app/rainy.png';
        break;
      case 'cloud':
      default:
        assetPath = 'assets/weather_app/cloud.png';
        break;
    }

    return SizedBox(
      width: 34,
      height: 34,
      child: Image.asset(
        assetPath,
        fit: BoxFit.contain,
      ),
    );
  }
}
