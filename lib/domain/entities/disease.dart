class Disease {
  final String id;
  final String name;
  final String category;
  final String description;
  final List<String> features;
  final String source;
  final String sourceUrl;

  Disease({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required List<String> features,
    required this.source,
    required this.sourceUrl,
  }) : features = List.unmodifiable(features);
}
