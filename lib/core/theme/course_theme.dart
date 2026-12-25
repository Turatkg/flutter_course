import 'package:material_ui/material_ui.dart';

import 'course_colors.dart';

/// Бирдиктүү өлчөмдөр жана бурч радиустары.
class CourseRadius {
  CourseRadius._();

  static const double sm = 10;
  static const double md = 14;
  static const double lg = 16;
  static const double xl = 20;
  static const double pill = 999;
}

/// Көп колдонулуучу карточка жана контейнер жасалгалары.
class CourseDecorations {
  CourseDecorations._();

  static BoxDecoration card({
    Color color = CourseColors.surface,
    Color borderColor = CourseColors.border,
    double borderWidth = 1,
    double radius = CourseRadius.lg,
    bool elevated = false,
  }) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: borderColor, width: borderWidth),
      boxShadow: elevated
          ? [
              BoxShadow(
                color: CourseColors.textPrimary.withValues(alpha: 0.05),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ]
          : null,
    );
  }

  static BoxDecoration heroCard({double radius = CourseRadius.xl}) {
    return BoxDecoration(
      gradient: CourseColors.heroGradient,
      borderRadius: BorderRadius.circular(radius),
      boxShadow: [
        BoxShadow(
          color: CourseColors.primary.withValues(alpha: 0.18),
          blurRadius: 16,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }
}

/// Бардык колдонмолор үчүн бирдиктүү Material 3 темасы.
class CourseTheme {
  CourseTheme._();

  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: CourseColors.primary,
      brightness: Brightness.light,
      primary: CourseColors.primary,
      onPrimary: Colors.white,
      secondary: CourseColors.info,
      onSecondary: Colors.white,
      error: CourseColors.error,
      onError: Colors.white,
      surface: CourseColors.surface,
      onSurface: CourseColors.textPrimary,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: CourseColors.background,
      appBarTheme: const AppBarTheme(
        backgroundColor: CourseColors.surface,
        foregroundColor: CourseColors.textPrimary,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: IconThemeData(color: CourseColors.textPrimary),
        titleTextStyle: TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.w700,
          color: CourseColors.textPrimary,
          letterSpacing: -0.2,
        ),
        shape: Border(
          bottom: BorderSide(color: CourseColors.border, width: 1),
        ),
      ),
      cardTheme: CardThemeData(
        color: CourseColors.surface,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(CourseRadius.lg),
          side: const BorderSide(color: CourseColors.border),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: CourseColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(0, 50),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(CourseRadius.md),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: CourseColors.textPrimary,
          side: const BorderSide(color: CourseColors.border, width: 1.2),
          minimumSize: const Size(0, 50),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(CourseRadius.md),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: CourseColors.primary,
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: CourseColors.primary,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: CourseColors.surface,
        hintStyle: const TextStyle(color: CourseColors.textHint),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(CourseRadius.md),
          borderSide: const BorderSide(color: CourseColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(CourseRadius.md),
          borderSide: const BorderSide(color: CourseColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(CourseRadius.md),
          borderSide: const BorderSide(color: CourseColors.primary, width: 1.8),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(CourseRadius.md),
          borderSide: const BorderSide(color: CourseColors.error, width: 1.4),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: CourseColors.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(CourseRadius.xl),
        ),
        titleTextStyle: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: CourseColors.textPrimary,
        ),
        contentTextStyle: const TextStyle(
          fontSize: 15,
          color: CourseColors.textSecondary,
          height: 1.45,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: CourseColors.textPrimary,
        contentTextStyle: const TextStyle(color: Colors.white, fontSize: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(CourseRadius.md),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: CourseColors.divider,
        thickness: 1,
        space: 1,
      ),
    );
  }
}
