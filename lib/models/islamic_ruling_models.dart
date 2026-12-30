class ShariahConditionItem {
  const ShariahConditionItem({
    required this.number,
    required this.title,
    required this.body,
  });

  final String number;
  final String title;
  final String body;
}

class ShariahReferenceItem {
  const ShariahReferenceItem({
    required this.category,
    required this.source,
    required this.summary,
    this.arabicQuote,
  });

  final String category;
  final String source;
  final String? arabicQuote;
  final String summary;
}
