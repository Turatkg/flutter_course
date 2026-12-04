import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';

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
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
      backgroundColor: const Color(0xfff0fdf4),
      surfaceTintColor: Colors.transparent,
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
                  color: Color(0xff0284c7),
                  size: 26,
                ),
                SizedBox(width: 10),
                Text(
                  'Шаарды тандоо',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // шаардын атын жазуучу жер
            TextField(
              controller: _cityController,
              autofocus: true,
              style: const TextStyle(fontSize: 16, color: AppColors.textDark),
              decoration: InputDecoration(
                hintText: "Өзүңүз издеген шаарды жазыңыз!",
                hintStyle: TextStyle(
                  color: AppColors.textDark.withValues(alpha: 0.5),
                ),
                prefixIcon: const Icon(Icons.search, color: Color(0xff0284c7)),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(
                    color: Colors.grey.withValues(alpha: 0.3),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(
                    color: Colors.grey.withValues(alpha: 0.3),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(
                    color: Color(0xff0284c7),
                    width: 1.8,
                  ),
                ),
              ),
              onSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: 16),
            const Text(
              'Тез тандоо',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 8),

            // Бул виджет, экранга батпай калган нерсени, автоматтык түрдө, кийинки сапка өткөрүп коет.
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: _popularCities.map((city) {
                return InkWell(
                  borderRadius: BorderRadius.circular(14),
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
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: const Color(0xff0284c7).withValues(alpha: 0.3),
                      ),
                    ),
                    child: Text(
                      city,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff0369a1),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 18),

            // Баскычтар
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Жокко чыгаруу'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff0284c7),
                    foregroundColor: Colors.white,
                    shape: BeveledRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(12),
                    ),
                  ),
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
