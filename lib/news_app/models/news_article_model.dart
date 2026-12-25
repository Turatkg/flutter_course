/// GNews API'ден келген бир жаңылыктын модели.
/// Оригинал текст менен катар автоматтык кыргызча котормосун да сактайт.
class NewsArticleModel {
  final String title;
  final String description;
  final String content;
  final String imageUrl;
  final String articleUrl;
  final String sourceName;
  final DateTime publishedAt;

  /// Кыргызчага автоматтык которулган аталыш жана кыскача мазмун.
  final String? titleKy;
  final String? descriptionKy;

  const NewsArticleModel({
    required this.title,
    required this.description,
    required this.content,
    required this.imageUrl,
    required this.articleUrl,
    required this.sourceName,
    required this.publishedAt,
    this.titleKy,
    this.descriptionKy,
  });

  /// Колдонуучу кыргызча режимди тандаса котормосун, болбосо оригиналды кайтарат.
  String displayTitle({required bool inKyrgyz}) =>
      (inKyrgyz && titleKy != null && titleKy!.isNotEmpty) ? titleKy! : title;

  String displayDescription({required bool inKyrgyz}) =>
      (inKyrgyz && descriptionKy != null && descriptionKy!.isNotEmpty)
          ? descriptionKy!
          : description;

  NewsArticleModel copyWithTranslation({
    String? titleKy,
    String? descriptionKy,
  }) {
    return NewsArticleModel(
      title: title,
      description: description,
      content: content,
      imageUrl: imageUrl,
      articleUrl: articleUrl,
      sourceName: sourceName,
      publishedAt: publishedAt,
      titleKy: titleKy ?? this.titleKy,
      descriptionKy: descriptionKy ?? this.descriptionKy,
    );
  }

  factory NewsArticleModel.fromJson(Map<String, dynamic> json) {
    final source = json['source'];
    final sourceName = source is Map<String, dynamic>
        ? (source['name'] ?? 'News').toString()
        : (json['sourceName'] ?? 'News').toString();

    return NewsArticleModel(
      title: (json['title'] ?? 'Аталышы жок').toString(),
      description: (json['description'] ?? '').toString(),
      content: (json['content'] ?? '').toString(),
      imageUrl: (json['image'] ?? json['imageUrl'] ?? '').toString(),
      articleUrl: (json['url'] ?? json['articleUrl'] ?? '').toString(),
      sourceName: sourceName,
      publishedAt:
          DateTime.tryParse((json['publishedAt'] ?? '').toString())
              ?.toLocal() ??
          DateTime.now(),
      titleKy: json['titleKy'] as String?,
      descriptionKy: json['descriptionKy'] as String?,
    );
  }

  /// Локалдык кэшке (`SharedPreferences`) сактоо үчүн Map форматына айландырат.
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'content': content,
      'imageUrl': imageUrl,
      'articleUrl': articleUrl,
      'sourceName': sourceName,
      'publishedAt': publishedAt.toIso8601String(),
      'titleKy': titleKy,
      'descriptionKy': descriptionKy,
    };
  }
}
