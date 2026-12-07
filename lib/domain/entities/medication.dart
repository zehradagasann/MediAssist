class Medication {
  final String id;
  final String name;
  final String category;
  final String description;
  final List<String> warnings;
  final String source;
  final String sourceUrl;

  Medication({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required List<String> warnings,
    required this.source,
    required this.sourceUrl,
  }) : warnings = List.unmodifiable(warnings);
}
