import 'package:flutter_course/core/theme/course_colors.dart';
import 'package:flutter_course/core/theme/course_theme.dart';
import 'package:material_ui/material_ui.dart';

import '../constants/news_colors.dart';
import '../models/news_article_model.dart';

/// Скриншоттогудай бир жаңылыктын карточкасы:
/// сол жакта сүрөт, оң жакта дата + аталышы + булак/убакыт, астында ичке сызык.
class NewsCard extends StatelessWidget {
  final NewsArticleModel article;
  final bool inKyrgyz;
  final VoidCallback onTap;

  const NewsCard({
    super.key,
    required this.article,
    required this.inKyrgyz,
    required this.onTap,
  });

  String _formatDate(DateTime date) {
    const months = [
      'янв',
      'фев',
      'мар',
      'апр',
      'май',
      'июн',
      'июл',
      'авг',
      'сен',
      'окт',
      'ноя',
      'дек',
    ];
    return '${date.day} ${months[date.month - 1]}, ${date.year}';
  }

  String _timeAgo(DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 60) {
      final mins = diff.inMinutes < 1 ? 1 : diff.inMinutes;
      return '$mins мүнөт мурун';
    }
    if (diff.inHours < 24) {
      return '${diff.inHours} саат мурун';
    }
    return '${diff.inDays} күн мурун';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 2),
      child: Material(
        color: CourseColors.surface,
        borderRadius: BorderRadius.circular(CourseRadius.lg),
        child: InkWell(
          borderRadius: BorderRadius.circular(CourseRadius.lg),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: CourseColors.border),
              borderRadius: BorderRadius.circular(CourseRadius.lg),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(CourseRadius.sm),
                  child: SizedBox(
                    width: 108,
                    height: 108,
                    child: article.imageUrl.isNotEmpty
                        ? Image.network(
                            article.imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => _placeholderImage(),
                          )
                        : _placeholderImage(),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _formatDate(article.publishedAt),
                        style: const TextStyle(
                          fontSize: 12,
                          color: NewsColors.textMuted,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        article.displayTitle(inKyrgyz: inKyrgyz),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: NewsColors.textDark,
                          height: 1.3,
                        ),
                      ),
                      if (article
                          .displayDescription(inKyrgyz: inKyrgyz)
                          .isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          article.displayDescription(inKyrgyz: inKyrgyz),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: NewsColors.textMuted,
                            height: 1.3,
                          ),
                        ),
                      ],
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              article.sourceName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: NewsColors.primary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            _timeAgo(article.publishedAt),
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: NewsColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _placeholderImage() {
    return Container(
      color: const Color(0xFFE2E8F0),
      child: const Center(
        child: Icon(
          Icons.newspaper_rounded,
          size: 36,
          color: NewsColors.textMuted,
        ),
      ),
    );
  }
}
