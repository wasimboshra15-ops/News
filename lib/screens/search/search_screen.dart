import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../data/news_repository.dart';
import '../../models/article.dart';
import '../../models/news_category.dart';
import '../../widgets/article_list_tile.dart';
import '../../widgets/empty_state.dart';
import '../article/article_preview_sheet.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({
    super.key,
    this.initialQuery = '',
    this.initialCategory,
    this.autofocus = true,
  });

  final String initialQuery;
  final NewsCategory? initialCategory;
  final bool autofocus;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  late String _query;
  late NewsCategory? _filter;

  @override
  void initState() {
    super.initState();
    _query = widget.initialQuery;
    _filter = widget.initialCategory;
    _controller.text = widget.initialQuery;
    _controller.selection =
        TextSelection.collapsed(offset: widget.initialQuery.length);
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _runSearch(String value) {
    setState(() => _query = value);
  }

  void _useTerm(String term) {
    _controller.text = term;
    _controller.selection = TextSelection.collapsed(offset: term.length);
    _focusNode.requestFocus();
    _runSearch(term);
  }

  void _submit(String value) {
    final cleaned = value.trim();
    if (cleaned.isEmpty) return;
    NewsRepository.instance.addRecentSearch(cleaned);
    _focusNode.unfocus();
    _runSearch(cleaned);
  }

  void _clear() {
    _controller.clear();
    _runSearch('');
    _focusNode.requestFocus();
  }

  void _openArticle(Article article) {
    _submit(_query);
    ArticlePreviewSheet.show(context, article);
  }

  @override
  Widget build(BuildContext context) {
    final repository = NewsRepository.instance;
    final results = repository.search(_query, category: _filter);
    final trimmed = _query.trim();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
              child: Row(
                children: [
                  _RoundButton(
                    icon: Icons.arrow_back_rounded,
                    semanticLabel: 'Back',
                    onTap: () => Navigator.of(context).maybePop(),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      height: 50,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: AppColors.strokeSoft),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.search_rounded,
                            size: 20,
                            color: AppColors.inkSecondary,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              controller: _controller,
                              focusNode: _focusNode,
                              autofocus: widget.autofocus,
                              textInputAction: TextInputAction.search,
                              cursorColor: AppColors.ink,
                              style: const TextStyle(
                                fontFamily: 'Manrope',
                                fontSize: 14.5,
                                fontWeight: FontWeight.w500,
                                color: AppColors.ink,
                              ),
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                isCollapsed: true,
                                hintText: 'Search news, topics and people',
                                hintStyle: TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.inkMuted,
                                ),
                              ),
                              onChanged: _runSearch,
                              onSubmitted: _submit,
                            ),
                          ),
                          if (_query.isNotEmpty)
                            IconButton(
                              onPressed: _clear,
                              visualDensity: VisualDensity.compact,
                              icon: const Icon(
                                Icons.close_rounded,
                                size: 18,
                                color: AppColors.inkSecondary,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 54,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                children: [
                  _FilterChip(
                    label: 'All',
                    selected: _filter == null,
                    onTap: () => setState(() => _filter = null),
                  ),
                  for (final category in NewsCategory.values)
                    _FilterChip(
                      label: category.label,
                      selected: _filter == category,
                      onTap: () => setState(
                        () => _filter = _filter == category ? null : category,
                      ),
                    ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: trimmed.isEmpty
                  ? _Suggestions(
                      recentSearches: repository.recentSearches,
                      trendingTopics: repository.trendingTopics,
                      onUseTerm: _useTerm,
                      onRemoveRecent: (term) {
                        repository.removeRecentSearch(term);
                        setState(() {});
                      },
                    )
                  : results.isEmpty
                      ? EmptyState(
                          icon: Icons.search_off_rounded,
                          title: 'No stories found',
                          message:
                              'Nothing matched “$trimmed”. Try a broader term '
                              'or a different category.',
                          action: TextButton(
                            onPressed: _clear,
                            child: const Text('Clear search'),
                          ),
                        )
                      : ListView(
                          padding: const EdgeInsets.fromLTRB(16, 6, 16, 28),
                          keyboardDismissBehavior:
                              ScrollViewKeyboardDismissBehavior.onDrag,
                          children: [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(2, 8, 2, 4),
                              child: Text(
                                '${results.length} '
                                '${results.length == 1 ? 'result' : 'results'}',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(letterSpacing: 1.6),
                              ),
                            ),
                            for (var index = 0;
                                index < results.length;
                                index++)
                              ArticleListTile(
                                article: results[index],
                                onTap: () => _openArticle(results[index]),
                                showDivider: index != results.length - 1,
                              ),
                          ],
                        ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Suggestions extends StatelessWidget {
  const _Suggestions({
    required this.recentSearches,
    required this.trendingTopics,
    required this.onUseTerm,
    required this.onRemoveRecent,
  });

  final List<String> recentSearches;
  final List<String> trendingTopics;
  final ValueChanged<String> onUseTerm;
  final ValueChanged<String> onRemoveRecent;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(22, 26, 22, 32),
      children: [
        if (recentSearches.isNotEmpty) ...[
          const _SectionLabel('Recent searches'),
          const SizedBox(height: 10),
          for (final term in recentSearches)
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => onUseTerm(term),
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.history_rounded,
                        size: 18,
                        color: AppColors.inkMuted,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          term,
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.w500),
                        ),
                      ),
                      IconButton(
                        onPressed: () => onRemoveRecent(term),
                        visualDensity: VisualDensity.compact,
                        icon: const Icon(
                          Icons.close_rounded,
                          size: 17,
                          color: AppColors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          const SizedBox(height: 30),
        ],
        const _SectionLabel('Trending now'),
        const SizedBox(height: 14),
        Wrap(
          spacing: 9,
          runSpacing: 9,
          children: [
            for (final topic in trendingTopics)
              ActionChip(
                onPressed: () => onUseTerm(topic),
                backgroundColor: AppColors.surface,
                side: const BorderSide(color: AppColors.stroke),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(999),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                label: Text(
                  topic,
                  style: const TextStyle(
                    fontFamily: 'Manrope',
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.inkSecondary,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label.toUpperCase(),
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
            letterSpacing: 1.8,
            color: AppColors.inkSecondary,
          ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Material(
        color: selected ? AppColors.ink : AppColors.surface,
        borderRadius: BorderRadius.circular(999),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(999),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: selected ? AppColors.ink : AppColors.strokeSoft,
              ),
            ),
            child: Text(
              label,
              style: TextStyle(
                fontFamily: 'Manrope',
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: selected ? AppColors.onAccent : AppColors.inkSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.icon,
    required this.semanticLabel,
    required this.onTap,
  });

  final IconData icon;
  final String semanticLabel;
  final VoidCallback onTap;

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
            semanticLabel: semanticLabel,
            size: 19,
            color: AppColors.ink,
          ),
        ),
      ),
    );
  }
}
