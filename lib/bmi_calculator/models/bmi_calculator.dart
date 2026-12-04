// Бул жерде BMI эсептөө логикасы, жыйынтык модели жана Gender enum жайгашат.

import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../constants/bmi_colors.dart';

/// Колдонуучунун жынысын белгилөө үчүн enum
enum Gender { male, female }

/// Эсептелген BMI жыйынтыгын сактоочу модель
class BmiResult {
  final double bmi;
  final String status;
  final String advice;
  final Color statusColor;

  const BmiResult({
    required this.bmi,
    required this.status,
    required this.advice,
    required this.statusColor,
  });

  /// BMI санын 1 ондук бөлүккө чейин форматтап берет (мисалы: "24.2")
  String get formattedBmi => bmi.toStringAsFixed(1);
}

/// BMI эсептөөчү класс
class BmiCalculator {
  final int heightCm;
  final int weightKg;

  const BmiCalculator({required this.heightCm, required this.weightKg});

  /// BMI формуласы: салмак (кг) / (бой (м))^2
  BmiResult calculate() {
    final heightInMeters = heightCm / 100;
    final bmi = weightKg / pow(heightInMeters, 2);

    if (bmi < 18.5) {
      return BmiResult(
        bmi: bmi,
        status: 'Салмагыңыз төмөн',
        advice: 'Сиздин дене салмагыңыз нормадан төмөн. Туура тамактанууга көңүл буруңуз жана бир аз көбүрөөк тамактаныңыз!',
        statusColor: BmiColors.resultUnderweight,
      );
    } else if (bmi < 25) {
      return BmiResult(
        bmi: bmi,
        status: 'Нормалдуу',
        advice: 'Сиздин дене салмагыңыз нормалдуу. Азаматсыз!',
        statusColor: BmiColors.resultNormal,
      );
    } else if (bmi < 30) {
      return BmiResult(
        bmi: bmi,
        status: 'Ашыкча салмак',
        advice: 'Сиздин дене салмагыңыз нормадан бир аз жогору. Көбүрөөк кыймылдап, спорт менен машыгыңыз!',
        statusColor: BmiColors.resultOverweight,
      );
    } else {
      return BmiResult(
        bmi: bmi,
        status: 'Семирүү',
        advice: 'Дене салмагыңыз жогору. Ден соолугуңуз үчүн дарыгер же диетолог менен кеңешкениңиз жакшы.',
        statusColor: BmiColors.resultObese,
      );
    }
  }
}
