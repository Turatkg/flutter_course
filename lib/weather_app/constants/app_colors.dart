// Бул жерде колдонмобуздун өңдөрү жана дизайн стили жайгашат.

import 'package:material_ui/material_ui.dart';

class AppColors {
  // экрандын негизги арткы фонунун градиент түстөрү
  static const Color gradientTop = Color(0xff5dd3f7);
  static const Color gradientMiddle = Color(0xff8fe4f8);
  static const Color gradientBottom = Color(0xffd1f4fc);

  // Негизги тексттердин өңү
  static const Color textDark = Color(0xff313341);

  // Карточкалардын тунук сыяктуу ак түстөрү
  static final Color cardBackground = Colors.white.withValues(alpha: 0.50);
  static final Color cardBorder = Colors.white.withValues(alpha: 0.65);

  // Карточкалардагы иконкалардын тегерек фону
  static const Color rainBg = Color(0xff08f5e9);
  static const Color rainIcon = Color(0xff2e7d32);

  static const Color windBg = Color(0xffffebee);
  static const Color windIcon = Color(0xffc62828);

  static const Color humidityBg = Color(0xffe3f2fd);
  static const Color humitidyIcon = Color(0xff1565c0);
}
