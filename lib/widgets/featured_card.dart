import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../data/news_repository.dart';
import '../models/article.dart';
import 'category_badge.dart';

class FeaturedCard extends StatelessWidget {
  const FeaturedCard({
    super.key,
    required this.article,
    required this.onTap,
    required this.width,
  });

  final Article article;
  final VoidCallback onTap;
  final double width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: 344,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Material(
          color: AppColors.surface,
          child: InkWell(
            onTap: onTap,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  article.image,
                  fit: BoxFit.cover,
                  cacheWidth: 1080,
                ),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: [0, 0.42, 0.72, 1],
                      colors: [
                        Color(0x3D000000),
                        Color(0x1A000000),
                        Color(0xCC000000),
                        Color(0xF2000000),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 18,
                  top: 18,
                  child: CategoryBadge(
                    label: article.category.label,
                    filled: true,
                  ),
                ),
                Positioned(
                  right: 18,
                  top: 18,
                  child: ValueListenableBuilder<Set<String>>(
                    valueListenable: NewsRepository.instance.savedIds,
                    builder: (context, saved, _) {
                      final isSaved = saved.contains(article.id);
                      return Material(
                        color: const Color(0x66000000),
                        shape: const CircleBorder(
                          side: BorderSide(color: Color(0x33FFFFFF)),
                        ),
                        child: InkWell(
                          onTap: () =>
                              NewsRepository.instance.toggleSaved(article.id),
                          customBorder: const CircleBorder(),
                          child: SizedBox(
                            width: 34,
                            height: 34,
                            child: Icon(
                              isSaved
                                  ? Icons.bookmark_rounded
                                  : Icons.bookmark_border_rounded,
                              semanticLabel: isSaved
                                  ? 'Remove from saved'
                                  : 'Save article',
                              size: 17,
                              color: AppColors.ink,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Positioned(
                  left: 18,
                  right: 18,
                  bottom: 18,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        article.title,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                              fontSize: 27,
                              height: 1.14,
                              color: AppColors.ink,
                            ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${article.author}  ·  '
                              '${article.readMinutes} min read',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: AppColors.inkSecondary),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Container(
                            width: 36,
                            height: 36,
                            decoration: const BoxDecoration(
                              color: AppColors.ink,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.north_east_rounded,
                              size: 17,
                              color: AppColors.onAccent,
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
}
