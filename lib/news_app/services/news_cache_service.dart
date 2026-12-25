import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/news_article_model.dart';

/// Локалдык сактагычтан алынган жаңылыктар пакети.
class CachedNewsBundle {
  final List<NewsArticleModel> techNews;
  final List<NewsArticleModel> weatherNews;
  final DateTime updatedAt;
  final bool isExpired;

  const CachedNewsBundle({
    required this.techNews,
    required this.weatherNews,
    required this.updatedAt,
    required this.isExpired,
  });
}

/// Жаңылыктарды түзмөктүн өзүндө (`SharedPreferences`) локалдык сактоо сервиси.
/// Колдонмого ар киргенде API сурамын кайра-кайра жөнөтпөй, белгилүү убакыт
/// (`autoRefreshInterval`) өткөндө гана автоматтык жаңылайт.
class NewsCacheService {
  static const String _techKey = 'news_cache_tech_v1';
  static const String _weatherKey = 'news_cache_weather_v1';
  static const String _updatedAtKey = 'news_cache_updated_at_v1';

  /// Автоматтык жаңылоо аралыгы (мисалы: ар 2 саатта бир жолу).
  static const Duration autoRefreshInterval = Duration(hours: 2);

  /// Локалдык сакталган жаңылыктарды окуйт. Эгер сактала элек болсо `null` кайтарат.
  Future<CachedNewsBundle?> loadCache() async {
    final prefs = await SharedPreferences.getInstance();
    final techRaw = prefs.getString(_techKey);
    final weatherRaw = prefs.getString(_weatherKey);
    final updatedAtRaw = prefs.getString(_updatedAtKey);

    if (techRaw == null || weatherRaw == null || updatedAtRaw == null) {
      return null;
    }

    final updatedAt = DateTime.tryParse(updatedAtRaw)?.toLocal();
    if (updatedAt == null) return null;

    try {
      final techList = (jsonDecode(techRaw) as List<dynamic>)
          .whereType<Map<String, dynamic>>()
          .map(NewsArticleModel.fromJson)
          .toList();
      final weatherList = (jsonDecode(weatherRaw) as List<dynamic>)
          .whereType<Map<String, dynamic>>()
          .map(NewsArticleModel.fromJson)
          .toList();

      if (techList.isEmpty && weatherList.isEmpty) return null;

      final isExpired =
          DateTime.now().difference(updatedAt) >= autoRefreshInterval;

      return CachedNewsBundle(
        techNews: techList,
        weatherNews: weatherList,
        updatedAt: updatedAt,
        isExpired: isExpired,
      );
    } catch (_) {
      return null;
    }
  }

  /// Жаңы жүктөлгөн (жана кыргызчага которулган) жаңылыктарды локалдык сактайт.
  Future<DateTime> saveCache({
    required List<NewsArticleModel> techNews,
    required List<NewsArticleModel> weatherNews,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();

    await prefs.setString(
      _techKey,
      jsonEncode(techNews.map((a) => a.toJson()).toList()),
    );
    await prefs.setString(
      _weatherKey,
      jsonEncode(weatherNews.map((a) => a.toJson()).toList()),
    );
    await prefs.setString(_updatedAtKey, now.toIso8601String());

    return now;
  }
}
