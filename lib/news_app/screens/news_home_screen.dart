import 'package:material_ui/material_ui.dart';

import '../constants/news_colors.dart';
import '../models/news_article_model.dart';
import '../services/news_cache_service.dart';
import '../services/news_service.dart';
import '../widgets/news_card.dart';
import 'news_detail_screen.dart';

/// News Aggregator башкы бети:
/// 1) Жогорку бөлүм: Жаңы технологияларга байланыштуу акыркы 3 маанилүү жаңылык.
/// 2) Төмөнкү бөлүм: Аба ырайына жана табигый кырсыктарга байланыштуу акыркы 2 жаңылык.
/// Бардык жаңылыктар автоматтык түрдө кыргызчага которулат (KY / EN которгучу бар).
class NewsHomeScreen extends StatefulWidget {
  const NewsHomeScreen({super.key});

  @override
  State<NewsHomeScreen> createState() => _NewsHomeScreenState();
}

class _NewsHomeScreenState extends State<NewsHomeScreen> {
  final NewsService _newsService = NewsService();
  final NewsCacheService _cacheService = NewsCacheService();

  List<NewsArticleModel> _techNews = [];
  List<NewsArticleModel> _weatherNews = [];
  List<NewsArticleModel>? _searchResults;

  bool _isLoading = true;
  bool _inKyrgyz = true;
  String? _errorMessage;
  String _activeSearchQuery = '';
  DateTime? _lastUpdatedAt;

  @override
  void initState() {
    super.initState();
    _initNews();
  }

  /// Алгач локалдык кэшти текшерет:
  /// - Эгер 2 саат өтө элек болсо, сакталган жаңылыктарды дароо көрсөтөт (API үнөмдөлөт).
  /// - Эгер кэш жок болсо же 2 сааттан ашса, интернеттен автоматтык жаңылайт.
  Future<void> _initNews() async {
    final cached = await _cacheService.loadCache();

    if (cached != null && !cached.isExpired) {
      if (!mounted) return;
      setState(() {
        _techNews = cached.techNews;
        _weatherNews = cached.weatherNews;
        _lastUpdatedAt = cached.updatedAt;
        _isLoading = false;
      });
      return;
    }

    await _loadAllNews();
  }

  /// Технология (3) жана аба ырайы (2) жаңылыктарын GNews'тен жүктөп,
  /// локалдык кэшке сактайт (кол менен жаңылоодо да ушул иштейт).
  Future<void> _loadAllNews() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _searchResults = null;
      _activeSearchQuery = '';
    });

    try {
      final tech = await _newsService.fetchTechNews(max: 3);
      final weather = await _newsService.fetchWeatherNews(max: 2);
      final savedAt = await _cacheService.saveCache(
        techNews: tech,
        weatherNews: weather,
      );

      if (!mounted) return;
      setState(() {
        _techNews = tech;
        _weatherNews = weather;
        _lastUpdatedAt = savedAt;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _errorMessage = error.toString();
        _isLoading = false;
      });
    }
  }

  /// Калкып турган издөө баскычы аркылуу каалаган темадагы жаңылыкты издөө.
  Future<void> _openSearchDialog() async {
    final controller = TextEditingController(text: _activeSearchQuery);

    final query = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Жаңылык издөө',
          style: TextStyle(
            color: NewsColors.textDark,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: TextField(
          controller: controller,
          autofocus: true,
          style: const TextStyle(color: NewsColors.textDark),
          textInputAction: TextInputAction.search,
          onSubmitted: (value) => Navigator.pop(dialogContext, value),
          decoration: InputDecoration(
            hintText: 'Мисалы: AI, Flutter, Flood...',
            hintStyle: const TextStyle(color: NewsColors.textMuted),
            prefixIcon: const Icon(
              Icons.search_rounded,
              color: NewsColors.primary,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text(
              'Жокко чыгаруу',
              style: TextStyle(color: NewsColors.textMuted),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogContext, controller.text),
            style: ElevatedButton.styleFrom(
              backgroundColor: NewsColors.primary,
              foregroundColor: Colors.white,
            ),
            child: const Text('Издөө'),
          ),
        ],
      ),
    );

    if (query == null || query.trim().isEmpty) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _activeSearchQuery = query.trim();
    });

    try {
      final results = await _newsService.searchNews(query.trim(), max: 5);
      if (!mounted) return;
      setState(() {
        _searchResults = results;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _errorMessage = error.toString();
        _isLoading = false;
      });
    }
  }

  void _openArticleDetail(NewsArticleModel article) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            NewsDetailScreen(article: article, initialInKyrgyz: _inKyrgyz),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NewsColors.background,
      appBar: AppBar(
        backgroundColor: NewsColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'News Aggregator',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        actions: [
          // Кол менен жаңылоо баскычы
          IconButton(
            tooltip: 'Жаңылыктарды жаңылоо',
            icon: const Icon(Icons.refresh_rounded, color: Colors.white),
            onPressed: _isLoading ? null : _loadAllNews,
          ),
          // Кыргызча / Оригинал тилди которуу баскычы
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
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            color: Colors.white,
            onSelected: (value) {
              if (value == 'refresh') {
                _loadAllNews();
              } else if (value == 'toggle_lang') {
                setState(() => _inKyrgyz = !_inKyrgyz);
              }
            },
            itemBuilder: (_) => [
              const PopupMenuItem(
                value: 'refresh',
                child: Text(
                  'Жаңылоо',
                  style: TextStyle(color: NewsColors.textDark),
                ),
              ),
              PopupMenuItem(
                value: 'toggle_lang',
                child: Text(
                  _inKyrgyz ? 'Оригинал тилде (EN)' : 'Кыргызчага которуу (KY)',
                  style: const TextStyle(color: NewsColors.textDark),
                ),
              ),
            ],
          ),
        ],
      ),
      body: _buildBody(),
      floatingActionButton: FloatingActionButton(
        backgroundColor: NewsColors.primary,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        onPressed: _openSearchDialog,
        child: const Icon(Icons.search_rounded, size: 28),
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(color: NewsColors.primary),
            SizedBox(height: 14),
            Text(
              'Жаңылыктар жүктөлүп, кыргызчага которулууда...',
              style: TextStyle(color: NewsColors.textMuted, fontSize: 14),
            ),
          ],
        ),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.wifi_off_rounded,
                size: 52,
                color: NewsColors.primary,
              ),
              const SizedBox(height: 12),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: NewsColors.textDark),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _loadAllNews,
                style: ElevatedButton.styleFrom(
                  backgroundColor: NewsColors.primary,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Кайра аракет кылуу'),
              ),
            ],
          ),
        ),
      );
    }

    // Эгер издөө натыйжасы активдүү болсо, аны көрсөтөбүз
    if (_searchResults != null) {
      return RefreshIndicator(
        color: NewsColors.primary,
        onRefresh: _loadAllNews,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 84),
          children: [
            Container(
              color: NewsColors.surfaceLight,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Издөө: "$_activeSearchQuery" (${_searchResults!.length})',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: NewsColors.textDark,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: _loadAllNews,
                    child: const Text(
                      'Башкы бет',
                      style: TextStyle(color: NewsColors.primary),
                    ),
                  ),
                ],
              ),
            ),
            if (_searchResults!.isEmpty)
              const Padding(
                padding: EdgeInsets.all(32),
                child: Center(
                  child: Text(
                    'Бул суроо боюнча жаңылык табылган жок.',
                    style: TextStyle(color: NewsColors.textMuted),
                  ),
                ),
              )
            else
              ..._searchResults!.map(
                (article) => NewsCard(
                  article: article,
                  inKyrgyz: _inKyrgyz,
                  onTap: () => _openArticleDetail(article),
                ),
              ),
          ],
        ),
      );
    }

    // Негизги экран: 3 технология жаңылыгы + 2 аба ырайы/кырсык жаңылыгы
    return RefreshIndicator(
      color: NewsColors.primary,
      onRefresh: _loadAllNews,
      child: ListView(
        padding: const EdgeInsets.only(bottom: 92),
        children: [
          if (_lastUpdatedAt != null)
            Container(
              color: const Color(0xFFFFF7ED),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            ),
          _buildSectionHeader(
            icon: Icons.memory_rounded,
            title: 'Жаңы технологиялар',
            badgeColor: NewsColors.techBadge,
            count: _techNews.length,
          ),
          ..._techNews.map(
            (article) => NewsCard(
              article: article,
              inKyrgyz: _inKyrgyz,
              onTap: () => _openArticleDetail(article),
            ),
          ),
          const SizedBox(height: 10),
          _buildSectionHeader(
            icon: Icons.thunderstorm_rounded,
            title: 'Аба ырайы жаңылыктары',
            badgeColor: NewsColors.weatherBadge,
            count: _weatherNews.length,
          ),
          ..._weatherNews.map(
            (article) => NewsCard(
              article: article,
              inKyrgyz: _inKyrgyz,
              onTap: () => _openArticleDetail(article),
            ),
          ),
          // Баарын окуп бүткөндөн кийин кол менен жаңыртуу баскычы
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
            child: OutlinedButton.icon(
              onPressed: _loadAllNews,
              icon: const Icon(
                Icons.refresh_rounded,
                color: NewsColors.primary,
              ),
              label: const Text(
                'Жаңы жаңылыктарды жүктөө',
                style: TextStyle(
                  color: NewsColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                side: const BorderSide(color: NewsColors.primary, width: 1.3),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader({
    required IconData icon,
    required String title,
    required Color badgeColor,
    required int count,
  }) {
    return Container(
      color: NewsColors.surfaceLight,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: badgeColor.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 18, color: badgeColor),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: NewsColors.textDark,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: badgeColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '$count жаңылык',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
