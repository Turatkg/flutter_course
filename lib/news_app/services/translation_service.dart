import 'dart:convert';

import 'package:http/http.dart' as http;

/// Текстти автоматтык түрдө кыргыз тилине (`ky`) которуу сервиси.
/// Кошумча API ачкыч талап кылбайт; эгер которуу ишке ашпай калса,
/// колдонмо токтоп калбастан оригинал текстти кайтарат.
class TranslationService {
  /// Бир эле текстти кайра-кайра которбош үчүн эстутумдагы кэш.
  final Map<String, String> _cache = {};

  Future<String> translateToKyrgyz(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return '';

    final cached = _cache[trimmed];
    if (cached != null) return cached;

    try {
      final uri = Uri.https('translate.googleapis.com', '/translate_a/single', {
        'client': 'gtx',
        'sl': 'auto',
        'tl': 'ky',
        'dt': 't',
        'q': trimmed,
      });

      final response = await http.get(uri).timeout(const Duration(seconds: 6));
      if (response.statusCode != 200) return trimmed;

      final decoded = jsonDecode(response.body);
      if (decoded is List && decoded.isNotEmpty && decoded[0] is List) {
        final buffer = StringBuffer();
        for (final segment in decoded[0] as List) {
          if (segment is List && segment.isNotEmpty && segment[0] != null) {
            buffer.write(segment[0].toString());
          }
        }
        final translated = buffer.toString().trim();
        if (translated.isNotEmpty) {
          _cache[trimmed] = translated;
          return translated;
        }
      }
    } catch (_) {
      // Тармак же тайм-аут болсо, оригинал текстти кайтара беребиз
    }

    return trimmed;
  }
}
