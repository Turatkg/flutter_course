import 'dart:convert';

import 'package:http/http.dart' as http;

import '../constants/api_keys.dart';
import '../models/news_article_model.dart';
import 'translation_service.dart';

/// GNews API аркылуу технология жана аба ырайы жаңылыктарын алып,
/// автоматтык түрдө кыргызчага которуп даярдоочу сервис.
class NewsService {
  final TranslationService _translator;

  /// GNews Free планында 1 секундада 1 гана сурамга уруксат берилет (код 429 болбошу үчүн).
  /// `static` болгондуктан экран кайра ачылса да убакытты эстейт.
  static DateTime? _lastGNewsResponseAt;

  NewsService({TranslationService? translator})
    : _translator = translator ?? TranslationService();

  /// Акыркы маанилүү 3 технология жаңылыгын алат.
  Future<List<NewsArticleModel>> fetchTechNews({int max = 3}) async {
    final uri = Uri.parse('${NewsApiKeys.baseUrl}/top-headlines').replace(
      queryParameters: {
        'category': 'technology',
        'lang': 'en',
        'max': '$max',
        'apikey': NewsApiKeys.gNewsApiKey,
      },
    );

    final articles = await _fetchArticles(uri);
    return _translateArticles(articles);
  }

  /// Аба ырайына жана табигый кырсыктарга (суу ташкыны, сел, торнадо, бороон)
  /// байланыштуу акыркы 2 маанилүү жаңылыкты алат.
  /// Эгер чоң кырсык жаңылыгы табылбаса, күнүмдүк аба ырайы жаңылыгын алып келет.
  Future<List<NewsArticleModel>> fetchWeatherNews({int max = 2}) async {
    final disasterUri = Uri.parse('${NewsApiKeys.baseUrl}/search').replace(
      queryParameters: {
        'q': 'flood OR tornado OR landslide OR hurricane OR storm OR wildfire',
        'lang': 'en',
        'sortby': 'publishedAt',
        'max': '$max',
        'apikey': NewsApiKeys.gNewsApiKey,
      },
    );

    var articles = await _fetchArticles(disasterUri);

    // Эгер өзгөчө кырсык жаңылыктары жетишсиз болсо, жалпы аба ырайы жаңылыгын кошобуз
    if (articles.length < max) {
      final fallbackUri = Uri.parse('${NewsApiKeys.baseUrl}/search').replace(
        queryParameters: {
          'q': 'weather forecast climate',
          'lang': 'en',
          'sortby': 'publishedAt',
          'max': '$max',
          'apikey': NewsApiKeys.gNewsApiKey,
        },
      );
      final fallbackArticles = await _fetchArticles(fallbackUri);
      final existingUrls = articles.map((a) => a.articleUrl).toSet();
      for (final item in fallbackArticles) {
        if (articles.length >= max) break;
        if (!existingUrls.contains(item.articleUrl)) {
          articles.add(item);
        }
      }
    }

    return _translateArticles(articles.take(max).toList());
  }

  /// Издөө баскычы аркылуу каалаган темадагы жаңылыктарды табат.
  Future<List<NewsArticleModel>> searchNews(String query, {int max = 5}) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return [];

    final uri = Uri.parse('${NewsApiKeys.baseUrl}/search').replace(
      queryParameters: {
        'q': trimmed,
        'lang': 'en',
        'sortby': 'publishedAt',
        'max': '$max',
        'apikey': NewsApiKeys.gNewsApiKey,
      },
    );

    final articles = await _fetchArticles(uri);
    return _translateArticles(articles);
  }

  Future<List<NewsArticleModel>> _fetchArticles(
    Uri uri, {
    int retryCount = 0,
  }) async {
    // GNews 1 сурам/секунд чектөөсүн сактоо (мурунку жооп келгенден бери 1.6 сек күтөбүз)
    if (_lastGNewsResponseAt != null) {
      final elapsed = DateTime.now().difference(_lastGNewsResponseAt!);
      const minGap = Duration(milliseconds: 1600);
      if (elapsed < minGap) {
        await Future<void>.delayed(minGap - elapsed);
      }
    }

    final response = await http.get(uri).timeout(const Duration(seconds: 12));
    _lastGNewsResponseAt = DateTime.now();

    // Эгер GNews 429 кайтарса, 2 секунд күтүп автоматтык түрдө 1 жолу кайра сурайбыз
    if (response.statusCode == 429 && retryCount < 1) {
      await Future<void>.delayed(const Duration(seconds: 2));
      return _fetchArticles(uri, retryCount: retryCount + 1);
    }

    if (response.statusCode == 429) {
      throw Exception(
        'GNews сурам чектөөсү (429). Бир нече секунддан кийин кайра аракет кылыңыз.',
      );
    }

    if (response.statusCode != 200) {
      throw Exception(
        'Жаңылыктарды жүктөөдө ката кетти (код: ${response.statusCode}).',
      );
    }

    final Map<String, dynamic> data =
        jsonDecode(response.body) as Map<String, dynamic>;
    final rawList = (data['articles'] as List<dynamic>?) ?? [];

    return rawList
        .whereType<Map<String, dynamic>>()
        .map(NewsArticleModel.fromJson)
        .toList();
  }

  /// Бардык жаңылыктарды параллель түрдө кыргызчага которот.
  Future<List<NewsArticleModel>> _translateArticles(
    List<NewsArticleModel> articles,
  ) {
    return Future.wait(
      articles.map((article) async {
        final results = await Future.wait([
          _translator.translateToKyrgyz(article.title),
          _translator.translateToKyrgyz(article.description),
        ]);
        return article.copyWithTranslation(
          titleKy: results[0],
          descriptionKy: results[1],
        );
      }),
    );
  }
}
