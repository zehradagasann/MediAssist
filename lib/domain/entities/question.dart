class Question {
  final String id;
  final String text;
  final List<String> options;
  final bool isRequired;

  Question({
    required this.id,
    required this.text,
    required List<String> options,
    this.isRequired = true,
  }) : options = List.unmodifiable(options);
}
