import 'package:material_ui/material_ui.dart';
import 'package:flutter_course/weather_app/models/weather_model.dart';

import '../constants/app_colors.dart';

class HourlyForecastWidget extends StatelessWidget {
  final List<HourlyForecast> hourlyList;

  const HourlyForecastWidget({super.key, required this.hourlyList});

  @override
  Widget build(BuildContext context) {
    return Column(
      // Бүгүнкү күндүн аба ырайы виджетинин үстүндөгү (Бүгүн, эртең, келерки 7 күн) деген үстү жагы
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Today',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Container(
                    width: 22,
                    height: 3,
                    decoration: BoxDecoration(
                      color: AppColors.textDark,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 18),
              Text(
                'Tomorrow',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textDark.withValues(alpha: 0.6),
                ),
              ),
              const Spacer(),
              Row(
                children: [
                  Text(
                    'Next 7 Days',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textDark.withValues(alpha: 0.75),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 12,
                    color: AppColors.textDark.withValues(alpha: 0.75),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        // Горизонталдуу скролл бөлүктү жасайбыз
        // SingleChildScrollView - виджети менен
        SingleChildScrollView(
          // Бул параметр өйдө-ылдый эмес, оңго жана солго скролл кылууга жардам берет
          scrollDirection: Axis.horizontal,
          // Scroll кылганда айфондогудай жумшак жылуусу үчүн
          physics: const BouncingScrollPhysics(),
          child: Row(
            // hourlyList ичиндеги ар бир элементти картага айлантып чыгарабыз
            children: hourlyList.map((item) {
              return _buildHourlyCard(item);
            }).toList(),
          ),
        ),
      ],
    );
  }

  // _buildHourlyCard - виджетин ушул жерге жасайбыз. Ар бир сааттык аба ырайы үчүн жеке карточка

  Widget _buildHourlyCard(HourlyForecast item) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: item.isCurrent
            ? Colors.white.withValues(alpha: 0.75)
            : Colors.white.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: item.isCurrent
              ? Colors.white
              : Colors.white.withValues(alpha: 0.4),
          width: 1.2,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            item.time,
            style: TextStyle(
              fontSize: 12,
              fontWeight: item.isCurrent ? FontWeight.bold : FontWeight.w500,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 6),
          _getWeatherIcon(item.weatherType),

          const SizedBox(height: 6),
          Text(
            '${item.temperature}°',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }

  // Аба ырайынын абалына жараша иконканы тандап алуу үчүн виджет

  Widget _getWeatherIcon(String type) {
    if (type == 'rain') {
      return const Icon(
        Icons.cloudy_snowing,
        color: Color(0xff29b6f6),
        size: 26,
      );
    } else if (type == 'sun') {
      return const Icon(
        Icons.wb_sunny_rounded,
        color: Color(0xffffb300),
        size: 26,
      );
    } else {
      return const Icon(Icons.cloud, color: Colors.white, size: 26);
    }
  }
}
