enum NewsCategory {
  general(
    label: 'General',
    tagline: 'The stories shaping the day',
  ),
  business(
    label: 'Business',
    tagline: 'Markets, deals and the economy',
  ),
  sports(
    label: 'Sports',
    tagline: 'The games people are talking about',
  );

  const NewsCategory({required this.label, required this.tagline});

  final String label;
  final String tagline;
}
