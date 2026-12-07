import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme/app_colors.dart';
import '../../data/news_repository.dart';
import '../../models/article.dart';
import '../../widgets/article_list_tile.dart';
import '../../widgets/brand_wordmark.dart';
import '../../widgets/category_badge.dart';

class ArticleScreen extends StatefulWidget {
  const ArticleScreen({super.key, required this.article});

  final Article article;

  @override
  State<ArticleScreen> createState() => _ArticleScreenState();
}

class _ArticleScreenState extends State<ArticleScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _copyLink() {
    Clipboard.setData(
      ClipboardData(text: 'https://news.app/articles/${widget.article.id}'),
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Article link copied to clipboard')),
    );
  }

  void _openArticle(Article article) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ArticleScreen(article: article),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final article = widget.article;
    final repository = NewsRepository.instance;
    final related = repository
        .byCategory(article.category)
        .where((item) => item.id != article.id)
        .take(3)
        .toList(growable: false);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            padding: const EdgeInsets.only(bottom: 8),
            child: Column(
              children: [
                _ArticleHero(article: article),
                Transform.translate(
                  offset: const Offset(0, -30),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(22, 26, 22, 34),
                    decoration: const BoxDecoration(
                      color: AppColors.background,
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(30)),
                      border: Border(
                        top: BorderSide(color: AppColors.strokeSoft),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CategoryBadge(label: article.category.label),
                            const Spacer(),
                            Text(
                              '${article.readMinutes} MIN READ',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(color: AppColors.inkSecondary),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        Text(
                          article.title,
                          style:
                              Theme.of(context).textTheme.headlineLarge?.copyWith(
                                    fontSize: 33,
                                    height: 1.14,
                                  ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          article.summary,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                fontFamily: 'PlayfairDisplay',
                                fontSize: 18.5,
                                height: 1.55,
                                color: AppColors.inkSecondary,
                              ),
                        ),
                        const SizedBox(height: 24),
                        _Byline(article: article),
                        const SizedBox(height: 22),
                        const Divider(),
                        const SizedBox(height: 24),
                        for (var index = 0; index < article.body.length; index++)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 20),
                            child: Text(
                              article.body[index],
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontSize: 16.5,
                                    height: 1.82,
                                    color: index == 0
                                        ? AppColors.ink
                                        : AppColors.inkSecondary,
                                  ),
                            ),
                          ),
                        if (article.body.length > 1) ...[
                          const SizedBox(height: 4),
                          _PullQuote(
                            quote: article.body[1].split('.').first.trim(),
                          ),
                          const SizedBox(height: 26),
                        ],
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final tag in article.tags)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 7,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(color: AppColors.stroke),
                                ),
                                child: Text(
                                  tag,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        color: AppColors.inkSecondary,
                                        fontSize: 11.5,
                                        letterSpacing: 0.3,
                                      ),
                                ),
                              ),
                          ],
                        ),
                        if (related.isNotEmpty) ...[
                          const SizedBox(height: 38),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'More from ${article.category.label}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall
                                      ?.copyWith(fontSize: 21),
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Icon(
                                Icons.arrow_outward_rounded,
                                size: 18,
                                color: AppColors.inkMuted,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          for (final item in related)
                            ArticleListTile(
                              article: item,
                              onTap: () => _openArticle(item),
                              showDivider: item != related.last,
                            ),
                        ],
                        const SizedBox(height: 34),
                        Center(
                          child: Column(
                            children: [
                              const BrandWordmark(fontSize: 24),
                              const SizedBox(height: 10),
                              Text(
                                'REPORTING WORTH YOUR TIME',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(letterSpacing: 2),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: _TopBar(
              scrollController: _scrollController,
              articleId: article.id,
              savedListenable: repository.savedIds,
              onToggleSaved: () => repository.toggleSaved(article.id),
              onShare: _copyLink,
            ),
          ),
        ],
      ),
    );
  }
}

class _ArticleHero extends StatelessWidget {
  const _ArticleHero({required this.article});

  final Article article;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            article.image,
            fit: BoxFit.cover,
            cacheWidth: 1280,
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0, 0.55, 1],
                colors: [
                  Color(0x66000000),
                  Color(0x11000000),
                  Color(0xFF0B0B0C),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Byline extends StatelessWidget {
  const _Byline({required this.article});

  final Article article;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 21,
          backgroundColor: AppColors.surfaceHigh,
          child: Text(
            article.authorInitials,
            style: const TextStyle(
              fontFamily: 'Manrope',
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.ink,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                article.author,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 3),
              Text(
                '${article.source}  ·  ${article.longDate}',
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(fontSize: 11.5),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PullQuote extends StatelessWidget {
  const _PullQuote({required this.quote});

  final String quote;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 18),
      decoration: const BoxDecoration(
        border: Border(
          left: BorderSide(color: AppColors.ink, width: 2),
        ),
      ),
      child: Text(
        quote,
        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontSize: 22,
              height: 1.4,
              color: AppColors.ink,
            ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.scrollController,
    required this.articleId,
    required this.savedListenable,
    required this.onToggleSaved,
    required this.onShare,
  });

  final ScrollController scrollController;
  final String articleId;
  final ValueListenable<Set<String>> savedListenable;
  final VoidCallback onToggleSaved;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          AnimatedBuilder(
            animation: scrollController,
            builder: (context, _) {
              double progress = 0;
              if (scrollController.hasClients &&
                  scrollController.position.hasContentDimensions) {
                final position = scrollController.position;
                final max = position.maxScrollExtent;
                if (max > 0) {
                  progress =
                      (position.pixels / max).clamp(0.0, 1.0).toDouble();
                }
              }
              return SizedBox(
                height: 2,
                child: LinearProgressIndicator(
                  value: progress,
                  backgroundColor: Colors.transparent,
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(AppColors.ink),
                  minHeight: 2,
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 8, 14, 0),
            child: Row(
              children: [
                _GlassButton(
                  icon: Icons.arrow_back_rounded,
                  semanticLabel: 'Back',
                  onTap: () => Navigator.of(context).maybePop(),
                ),
                const Spacer(),
                ValueListenableBuilder<Set<String>>(
                  valueListenable: savedListenable,
                  builder: (context, saved, _) {
                    final active = saved.contains(articleId);
                    return _GlassButton(
                      icon: active
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      semanticLabel:
                          active ? 'Remove from saved' : 'Save article',
                      onTap: onToggleSaved,
                    );
                  },
                ),
                const SizedBox(width: 10),
                _GlassButton(
                  icon: Icons.ios_share_rounded,
                  semanticLabel: 'Share article',
                  onTap: onShare,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GlassButton extends StatelessWidget {
  const _GlassButton({
    required this.icon,
    required this.semanticLabel,
    required this.onTap,
  });

  final IconData icon;
  final String semanticLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Material(
          color: const Color(0x4D000000),
          shape: const CircleBorder(
            side: BorderSide(color: Color(0x33FFFFFF)),
          ),
          child: InkWell(
            onTap: onTap,
            customBorder: const CircleBorder(),
            child: SizedBox(
              width: 44,
              height: 44,
              child: Icon(
                icon,
                semanticLabel: semanticLabel,
                size: 20,
                color: AppColors.ink,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
