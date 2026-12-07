import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../data/news_repository.dart';
import '../../models/article.dart';
import '../../models/news_category.dart';
import '../../widgets/article_card.dart';
import '../../widgets/article_list_tile.dart';
import '../../widgets/brand_wordmark.dart';
import '../../widgets/featured_card.dart';
import '../../widgets/search_bar_button.dart';
import '../../widgets/section_header.dart';
import '../article/article_preview_sheet.dart';
import '../search/search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _homeCategories = [
    NewsCategory.general,
    NewsCategory.business,
    NewsCategory.sports,
  ];

  final PageController _featuredController = PageController(viewportFraction: 0.92);
  int _featuredIndex = 0;

  @override
  void dispose() {
    _featuredController.dispose();
    super.dispose();
  }

  void _openArticle(Article article) {
    ArticlePreviewSheet.show(context, article);
  }

  void _openSearch() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const SearchScreen()),
    );
  }

  void _openCategory(NewsCategory category) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SearchScreen(
          initialQuery: category.label,
          initialCategory: category,
          autofocus: false,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final repository = NewsRepository.instance;
    final featured = repository.featured;
    final latest = repository.latest(limit: 5);
    final horizontalPadding = MediaQuery.sizeOf(context).width * 0.05;

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0, 0.28, 1],
            colors: [
              Color(0xFF141416),
              AppColors.background,
              AppColors.background,
            ],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 42),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(horizontalPadding, 10, horizontalPadding, 0),
                  child: Row(
                    children: [
                      const BrandWordmark(fontSize: 31),
                      const Spacer(),
                      _HeaderAction(
                        icon: Icons.search_rounded,
                        onTap: _openSearch,
                        semanticLabel: 'Search',
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 26),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _todayLabel(),
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: AppColors.inkMuted,
                              letterSpacing: 1.9,
                            ),
                      ),
                      const SizedBox(height: 9),
                      Text(
                        'Good Morning',
                        style:
                            Theme.of(context).textTheme.headlineLarge?.copyWith(
                                  fontSize: 38,
                                  letterSpacing: -0.8,
                                ),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        'Here is some news for you.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: AppColors.inkSecondary,
                              fontSize: 15.5,
                            ),
                      ),
                      const SizedBox(height: 20),
                      SearchBarButton(onTap: _openSearch),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                  child: const SectionHeader(title: 'Top stories'),
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                  child: SizedBox(
                    height: 344,
                    child: PageView.builder(
                      controller: _featuredController,
                      padEnds: false,
                      itemCount: featured.length,
                      onPageChanged: (index) {
                        setState(() => _featuredIndex = index);
                      },
                      itemBuilder: (context, index) {
                        return Align(
                          alignment: Alignment.centerLeft,
                          child: FeaturedCard(
                            article: featured[index],
                            width: (MediaQuery.sizeOf(context).width -
                                    horizontalPadding * 2) *
                                0.92,
                            onTap: () => _openArticle(featured[index]),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (var index = 0; index < featured.length; index++)
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 240),
                          curve: Curves.easeOutCubic,
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          height: 4,
                          width: index == _featuredIndex ? 20 : 5,
                          decoration: BoxDecoration(
                            color: index == _featuredIndex
                                ? AppColors.ink
                                : AppColors.stroke,
                            borderRadius: BorderRadius.circular(99),
                          ),
                        ),
                    ],
                  ),
                ),
                for (final category in _homeCategories) ...[
                  const SizedBox(height: 34),
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: horizontalPadding),
                    child: SectionHeader(
                      title: category.label,
                      onSeeAll: () => _openCategory(category),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 248,
                    child: ListView.separated(
                      padding:
                          EdgeInsets.symmetric(horizontal: horizontalPadding),
                      scrollDirection: Axis.horizontal,
                      itemCount: repository.byCategory(category).length,
                      separatorBuilder: (_, _) => const SizedBox(width: 14),
                      itemBuilder: (context, index) {
                        final article = repository.byCategory(category)[index];
                        return ArticleCard(
                          article: article,
                          onTap: () => _openArticle(article),
                        );
                      },
                    ),
                  ),
                ],
                const SizedBox(height: 38),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                  child: const SectionHeader(title: 'Latest stories'),
                ),
                const SizedBox(height: 6),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                  child: Column(
                    children: [
                      for (var index = 0; index < latest.length; index++)
                        ArticleListTile(
                          article: latest[index],
                          onTap: () => _openArticle(latest[index]),
                          showDivider: index != latest.length - 1,
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                Center(
                  child: Column(
                    children: [
                      const BrandWordmark(fontSize: 25),
                      const SizedBox(height: 10),
                      Text(
                        'YOU ARE ALL CAUGHT UP',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              letterSpacing: 2.1,
                            ),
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

  String _todayLabel() {
    const weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    final now = DateTime.now();
    return '${weekdays[now.weekday - 1]} · ${months[now.month - 1]} ${now.day}'
        .toUpperCase();
  }
}

class _HeaderAction extends StatelessWidget {
  const _HeaderAction({
    required this.icon,
    required this.onTap,
    required this.semanticLabel,
  });

  final IconData icon;
  final VoidCallback onTap;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      shape: const CircleBorder(
        side: BorderSide(color: AppColors.strokeSoft),
      ),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 42,
          height: 42,
          child: Icon(
            icon,
            size: 19,
            color: AppColors.ink,
            semanticLabel: semanticLabel,
          ),
        ),
      ),
    );
  }
}
