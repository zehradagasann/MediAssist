class TrainingHistoryEntry {
  final String id;
  final DateTime createdAt;
  final String title;
  final int? questionCount;
  final String? selection;
  final String status;
  final List<String> candidates;

  TrainingHistoryEntry({
    required this.id,
    required this.createdAt,
    required this.title,
    required this.status,
    required List<String> candidates,
    this.questionCount,
    this.selection,
  }) : candidates = List.unmodifiable(candidates);

  Map<String, Object?> toJson() => {
    'id': id,
    'createdAt': createdAt.toIso8601String(),
    'title': title,
    'questionCount': questionCount,
    'selection': selection,
    'status': status,
    'candidates': candidates,
  };

  factory TrainingHistoryEntry.fromJson(Map<String, dynamic> json) {
    return TrainingHistoryEntry(
      id: json['id'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      title: json['title'] as String,
      questionCount: json['questionCount'] as int?,
      selection: json['selection'] as String?,
      status: json['status'] as String,
      candidates: List<String>.from(json['candidates'] as List),
    );
  }
}
