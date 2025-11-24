class Dua {
  final int id;
  final String category;
  final String situation;
  final String arabic;
  final String transliteration;
  final String translation;
  final String guideline;
  final List<String> keywords;

  Dua({
    required this.id,
    required this.category,
    required this.situation,
    required this.arabic,
    required this.transliteration,
    required this.translation,
    required this.guideline,
    required this.keywords,
  });
}
