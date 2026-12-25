import 'package:flutter_course/core/theme/course_colors.dart';
import 'package:flutter_course/core/theme/course_theme.dart';
import 'package:flutter_course/weather_app/models/weather_model.dart';
import 'package:material_ui/material_ui.dart';

class HourlyForecastWidget extends StatelessWidget {
  final List<HourlyForecast> hourlyList;

  const HourlyForecastWidget({super.key, required this.hourlyList});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: Row(
            children: [
              const Text(
                'Today',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: CourseColors.textPrimary,
                ),
              ),
              const SizedBox(width: 22),
              const Text(
                'Tomorrow',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: CourseColors.textMuted,
                ),
              ),
              const Spacer(),
              const Row(
                children: [
                  Text(
                    'Next 7 Days',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: CourseColors.primary,
                    ),
                  ),
                  SizedBox(width: 6),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 12,
                    color: CourseColors.primary,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Stack(
          alignment: Alignment.centerLeft,
          children: [
            Container(
              width: double.infinity,
              height: 1,
              color: CourseColors.border,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 12),
              child: Container(
                width: 22,
                height: 4,
                decoration: BoxDecoration(
                  color: CourseColors.primary,
                  borderRadius: BorderRadius.circular(CourseRadius.pill),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: hourlyList.map(_buildHourlyCard).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildHourlyCard(HourlyForecast item) {
    return Container(
      width: 66,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
      decoration: BoxDecoration(
        color: item.isCurrent ? CourseColors.primary : CourseColors.surface,
        borderRadius: BorderRadius.circular(CourseRadius.xl),
        border: Border.all(
          color: item.isCurrent ? CourseColors.primary : CourseColors.border,
        ),
        boxShadow: item.isCurrent
            ? [
                BoxShadow(
                  color: CourseColors.primary.withValues(alpha: 0.22),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            item.time,
            style: TextStyle(
              fontSize: 12,
              fontWeight: item.isCurrent ? FontWeight.w700 : FontWeight.w500,
              color: item.isCurrent ? Colors.white : CourseColors.textMuted,
            ),
          ),
          const SizedBox(height: 8),
          _getWeatherIcon(item.weatherType),
          const SizedBox(height: 8),
          Text(
            '${item.temperature}°',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: item.isCurrent ? Colors.white : CourseColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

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
      width: 32,
      height: 32,
      child: Image.asset(assetPath, fit: BoxFit.contain),
    );
  }
}
