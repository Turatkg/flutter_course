import 'package:material_ui/material_ui.dart';

import '../constants/quiz_colors.dart';
import '../data/country_quiz_data.dart';
import '../models/continent_model.dart';
import '../widgets/continent_card.dart';
import 'country_quiz_screen.dart';

/// Country Quiz башкы бети — дүйнөнүн 6 континентин тандоо экраны.
class ContinentsScreen extends StatelessWidget {
  const ContinentsScreen({super.key});

  void _onContinentTap(BuildContext context, ContinentModel continent) {
    if (!continent.hasQuestions) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${continent.name} өлкөлөрү жакында кошулат!'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: CountryQuizColors.textDark,
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CountryQuizScreen(continent: continent),
      ),
    );
  }

  void _showRulesDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Оюндун эрежеси',
          style: TextStyle(
            color: CountryQuizColors.textDark,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: const Text(
          '• Континентти тандап, борбор шаардын сүрөтүнө карап кайсы өлкө экенин табыңыз.\n'
          '• Сизде 3 жүрөк (мүмкүнчүлүк) бар.\n'
          '• 3 ката кетирсеңиз, тест кайра башынан башталат.\n'
          '• Жардам (лампочка) 2 туура эмес жоопту өчүрүп берет.',
          style: TextStyle(color: CountryQuizColors.textDark, height: 1.45),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text(
              'Түшүнүктүү',
              style: TextStyle(
                color: CountryQuizColors.settingsBlue,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const continents = CountryQuizData.continents;

    return Scaffold(
      backgroundColor: CountryQuizColors.surface,
      appBar: AppBar(
        backgroundColor: CountryQuizColors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        iconTheme: const IconThemeData(color: CountryQuizColors.textDark),
        title: const Text(
          'Capitals of the World',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: CountryQuizColors.textDark,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Эрежелер',
            icon: const Icon(
              Icons.settings_outlined,
              color: CountryQuizColors.settingsBlue,
              size: 26,
            ),
            onPressed: () => _showRulesDialog(context),
          ),
          IconButton(
            tooltip: 'Маалымат',
            icon: const Icon(
              Icons.more_vert_rounded,
              color: CountryQuizColors.textDark,
            ),
            onPressed: () => _showRulesDialog(context),
          ),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(
            height: 1,
            thickness: 1,
            indent: 16,
            endIndent: 16,
            color: CountryQuizColors.textDark,
          ),
        ),
      ),
      body: SafeArea(
        child: GridView.builder(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          itemCount: continents.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 18,
            crossAxisSpacing: 18,
            childAspectRatio: 0.78,
          ),
          itemBuilder: (context, index) {
            final continent = continents[index];
            return ContinentCard(
              continent: continent,
              onTap: () => _onContinentTap(context, continent),
            );
          },
        ),
      ),
    );
  }
}
