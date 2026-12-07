import 'news_category.dart';

class Article {
  const Article({
    required this.id,
    required this.title,
    required this.summary,
    required this.body,
    required this.image,
    required this.category,
    required this.author,
    required this.source,
    required this.publishedAt,
    required this.readMinutes,
    required this.tags,
    this.isFeatured = false,
  });

  final String id;
  final String title;
  final String summary;
  final List<String> body;
  final String image;
  final NewsCategory category;
  final String author;
  final String source;
  final DateTime publishedAt;
  final int readMinutes;
  final List<String> tags;
  final bool isFeatured;

  String get authorInitials {
    final parts = author.trim().split(RegExp(r'\s+'));
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts.first.substring(0, 1) + parts.last.substring(0, 1))
        .toUpperCase();
  }

  String get timeAgo {
    final difference = DateTime.now().difference(publishedAt);
    if (difference.inMinutes < 1) return 'Just now';
    if (difference.inMinutes < 60) return '${difference.inMinutes}m ago';
    if (difference.inHours < 24) return '${difference.inHours}h ago';
    if (difference.inDays == 1) return 'Yesterday';
    if (difference.inDays < 7) return '${difference.inDays}d ago';
    return formatDate(publishedAt);
  }

  String get longDate => formatDate(publishedAt);

  static String formatDate(DateTime date) {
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
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}
