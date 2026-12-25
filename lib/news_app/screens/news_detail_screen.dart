import 'package:material_ui/material_ui.dart';

import '../constants/news_colors.dart';
import '../models/news_article_model.dart';
import '../services/article_reader_service.dart';

/// Тандалган жаңылыкты толук окуу бети.
/// Шилтемеден макаланын толук текстин жүктөп, автоматтык түрдө кыргызчага которот.
/// Жогору жактан `KY / EN` баскычы менен каалаган тилде окууга болот.
class NewsDetailScreen extends StatefulWidget {
  final NewsArticleModel article;
  final bool initialInKyrgyz;

  const NewsDetailScreen({
    super.key,
    required this.article,
    this.initialInKyrgyz = true,
  });

  @override
  State<NewsDetailScreen> createState() => _NewsDetailScreenState();
}

class _NewsDetailScreenState extends State<NewsDetailScreen> {
  final ArticleReaderService _readerService = ArticleReaderService();

  late bool _inKyrgyz;
  bool _isLoadingFullText = true;
  FullArticleContent? _fullContent;

  @override
  void initState() {
    super.initState();
    _inKyrgyz = widget.initialInKyrgyz;
    _loadFullArticle();
  }

  Future<void> _loadFullArticle() async {
    final content = await _readerService.fetchFullArticle(widget.article);
    if (!mounted) return;
    setState(() {
      _fullContent = content;
      _isLoadingFullText = false;
    });
  }

  String _formatFullDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');
    return '$day.$month.${date.year} • $hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    final article = widget.article;
    final paragraphs = _fullContent?.paragraphs(inKyrgyz: _inKyrgyz);

    return Scaffold(
      backgroundColor: NewsColors.background,
      appBar: AppBar(
        backgroundColor: NewsColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: Text(
          article.sourceName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        actions: [
          TextButton(
            onPressed: () => setState(() => _inKyrgyz = !_inKyrgyz),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                _inKyrgyz ? 'KY' : 'EN',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (article.imageUrl.isNotEmpty)
              Image.network(
                article.imageUrl,
                width: double.infinity,
                height: 230,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => const SizedBox.shrink(),
              ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.schedule_rounded,
                        size: 16,
                        color: NewsColors.textMuted,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        _formatFullDate(article.publishedAt),
                        style: const TextStyle(
                          fontSize: 13,
                          color: NewsColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    article.displayTitle(inKyrgyz: _inKyrgyz),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: NewsColors.textDark,
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Толук макала жүктөлүп жатканда кыскача мазмун + жүктөлүү индикатору
                  if (_isLoadingFullText) ...[
                    if (article
                        .displayDescription(inKyrgyz: _inKyrgyz)
                        .isNotEmpty)
                      Text(
                        article.displayDescription(inKyrgyz: _inKyrgyz),
                        style: const TextStyle(
                          fontSize: 16,
                          color: NewsColors.textDark,
                          height: 1.6,
                        ),
                      ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: NewsColors.surfaceLight,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        children: [
                          SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.2,
                              color: NewsColors.primary,
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Толук макала жүктөлүп, кыргызчага которулууда...',
                              style: TextStyle(
                                fontSize: 13,
                                color: NewsColors.textMuted,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ] else if (paragraphs != null && paragraphs.isNotEmpty) ...[
                    // Толук макаланын абзацтары
                    for (int i = 0; i < paragraphs.length; i++) ...[
                      Text(
                        paragraphs[i],
                        style: TextStyle(
                          fontSize: i == 0 ? 16.5 : 15.5,
                          fontWeight:
                              i == 0 ? FontWeight.w500 : FontWeight.normal,
                          color: NewsColors.textDark,
                          height: 1.65,
                        ),
                      ),
                      if (i < paragraphs.length - 1) const SizedBox(height: 14),
                    ],
                  ] else if (article
                      .displayDescription(inKyrgyz: _inKyrgyz)
                      .isNotEmpty) ...[
                    Text(
                      article.displayDescription(inKyrgyz: _inKyrgyz),
                      style: const TextStyle(
                        fontSize: 16,
                        color: NewsColors.textDark,
                        height: 1.6,
                      ),
                    ),
                  ],

                  if (article.articleUrl.isNotEmpty) ...[
                    const SizedBox(height: 28),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: NewsColors.surfaceLight,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Булак: ${article.sourceName}',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: NewsColors.textMuted,
                            ),
                          ),
                          const SizedBox(height: 4),
                          SelectableText(
                            article.articleUrl,
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: NewsColors.techBadge,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
