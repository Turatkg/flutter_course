import 'package:http/http.dart' as http;

import '../models/news_article_model.dart';
import 'translation_service.dart';

/// Толук макаланын оригинал жана кыргызча которулган абзацтары.
class FullArticleContent {
  final List<String> originalParagraphs;
  final List<String> kyrgyzParagraphs;
  final bool isFullArticle;

  const FullArticleContent({
    required this.originalParagraphs,
    required this.kyrgyzParagraphs,
    required this.isFullArticle,
  });

  List<String> paragraphs({required bool inKyrgyz}) =>
      inKyrgyz ? kyrgyzParagraphs : originalParagraphs;
}

/// Жаңылыктын шилтемесинен (`articleUrl`) толук макаланын текстин алып,
/// тазалап жана автоматтык түрдө кыргыз тилине которуп берүүчү сервис.
class ArticleReaderService {
  final TranslationService _translator;

  ArticleReaderService({TranslationService? translator})
    : _translator = translator ?? TranslationService();

  Future<FullArticleContent> fetchFullArticle(NewsArticleModel article) async {
    final extracted = await _extractParagraphsFromUrl(article.articleUrl);

    if (extracted.length >= 2) {
      final translated = await _translateParagraphs(extracted);
      return FullArticleContent(
        originalParagraphs: extracted,
        kyrgyzParagraphs: translated,
        isFullArticle: true,
      );
    }

    // Эгер сайт толук окууга уруксат бербесе (мисалы, paywall), GNews берген текстти көрсөтөбүз
    final fallbackOriginal = _buildFallbackParagraphs(article);
    final fallbackKy = await _translateParagraphs(fallbackOriginal);
    return FullArticleContent(
      originalParagraphs: fallbackOriginal,
      kyrgyzParagraphs: fallbackKy,
      isFullArticle: false,
    );
  }

  Future<List<String>> _extractParagraphsFromUrl(String url) async {
    if (url.trim().isEmpty) return [];

    try {
      final response = await http
          .get(
            Uri.parse(url),
            headers: const {
              'User-Agent':
                  'Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X) '
                  'AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0 '
                  'Mobile/15E148 Safari/604.1',
              'Accept': 'text/html,application/xhtml+xml',
            },
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200 || response.body.isEmpty) return [];

      var html = response.body;

      // Керексиз бөлүктөрдү (script, style, меню, footer) алып салабыз
      html = html.replaceAll(
        RegExp(
          r'<(script|style|noscript|nav|footer|header|aside)[^>]*>[\s\S]*?<\/\1>',
          caseSensitive: false,
        ),
        ' ',
      );

      // Бардык <p>...</p> абзацтарын бөлүп алабыз
      final matches = RegExp(
        r'<p[^>]*>([\s\S]*?)<\/p>',
        caseSensitive: false,
      ).allMatches(html);

      final paragraphs = <String>[];
      final seen = <String>{};

      for (final match in matches) {
        final raw = match.group(1) ?? '';
        final clean = _cleanHtmlText(raw);

        if (_isValidArticleParagraph(clean) && seen.add(clean)) {
          paragraphs.add(clean);
          // Ылдам жүктөлүп жана которулушу үчүн 14 абзацка чейин алабыз
          if (paragraphs.length >= 14) break;
        }
      }

      return paragraphs;
    } catch (_) {
      return [];
    }
  }

  String _cleanHtmlText(String raw) {
    var text = raw.replaceAll(RegExp(r'<[^>]+>'), ' ');

    const entities = {
      '&nbsp;': ' ',
      '&amp;': '&',
      '&quot;': '"',
      '&#39;': "'",
      '&apos;': "'",
      '&lt;': '<',
      '&gt;': '>',
      '&mdash;': '—',
      '&ndash;': '–',
      '&lsquo;': "'",
      '&rsquo;': "'",
      '&ldquo;': '"',
      '&rdquo;': '"',
      '&hellip;': '...',
    };

    entities.forEach((key, value) {
      text = text.replaceAll(key, value);
    });

    // Сан түрүндөгү HTML белгилерин (мисалы &#8217;) декоддоо
    text = text.replaceAllMapped(RegExp(r'&#(\d+);'), (match) {
      final code = int.tryParse(match.group(1) ?? '');
      return code != null ? String.fromCharCode(code) : '';
    });

    return text.replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  bool _isValidArticleParagraph(String text) {
    if (text.length < 55) return false;
    final lower = text.toLowerCase();
    const junkKeywords = [
      'cookie',
      'privacy policy',
      'terms of service',
      'all rights reserved',
      'subscribe now',
      'sign up for',
      'enable javascript',
      'advertisement',
    ];
    for (final keyword in junkKeywords) {
      if (lower.contains(keyword)) return false;
    }
    return true;
  }

  List<String> _buildFallbackParagraphs(NewsArticleModel article) {
    final result = <String>[];
    if (article.description.trim().isNotEmpty) {
      result.add(article.description.trim());
    }
    final cleanedContent = article.content
        .replaceAll(RegExp(r'\s*\[\d+\s*chars\]\s*$'), '')
        .trim();
    if (cleanedContent.isNotEmpty && cleanedContent != article.description) {
      result.add(cleanedContent);
    }
    return result;
  }

  /// Абзацтарды параллель түрдө кыргыз тилине которот.
  Future<List<String>> _translateParagraphs(List<String> paragraphs) {
    return Future.wait(paragraphs.map(_translator.translateToKyrgyz));
  }
}
