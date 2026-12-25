import 'package:flutter_course/core/theme/course_colors.dart';
import 'package:flutter_course/core/theme/course_theme.dart';
import 'package:material_ui/material_ui.dart';

class CitySearchDialog extends StatefulWidget {
  final Function(String cityName) onCitySelected;

  const CitySearchDialog({super.key, required this.onCitySelected});

  @override
  State<CitySearchDialog> createState() => _CitySearchDialogState();
}

class _CitySearchDialogState extends State<CitySearchDialog> {
  final TextEditingController _cityController = TextEditingController();
  final List<String> _popularCities = [
    'Bishkek',
    'Osh',
    'Karakol',
    'Naryn',
    'Talas',
    'Jalal-Abad',
    'Batken',
    'Moscow',
  ];

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  void _submit() {
    final query = _cityController.text.trim();
    if (query.isNotEmpty) {
      widget.onCitySelected(query);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(
                  Icons.location_city_rounded,
                  color: CourseColors.primary,
                  size: 24,
                ),
                SizedBox(width: 10),
                Text(
                  'Шаарды тандоо',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: CourseColors.textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _cityController,
              autofocus: true,
              style: const TextStyle(
                fontSize: 15,
                color: CourseColors.textPrimary,
              ),
              decoration: const InputDecoration(
                hintText: 'Өзүңүз издеген шаарды жазыңыз',
                prefixIcon: Icon(
                  Icons.search_rounded,
                  color: CourseColors.primary,
                ),
              ),
              onSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: 16),
            const Text(
              'Тез тандоо',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: CourseColors.textMuted,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: _popularCities.map((city) {
                return InkWell(
                  borderRadius: BorderRadius.circular(CourseRadius.pill),
                  onTap: () {
                    widget.onCitySelected(city);
                    Navigator.pop(context);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: CourseColors.primarySoft,
                      borderRadius: BorderRadius.circular(CourseRadius.pill),
                      border: Border.all(color: CourseColors.primaryBorder),
                    ),
                    child: Text(
                      city,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: CourseColors.primaryDark,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Жокко чыгаруу'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _submit,
                  child: const Text('Көрсөтүү'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
