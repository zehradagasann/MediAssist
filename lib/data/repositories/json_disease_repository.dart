import 'dart:convert';

import '../../domain/entities/disease.dart';
import '../../domain/repositories/disease_repository.dart';

class JsonDiseaseRepository implements DiseaseRepository {
  final Future<String> Function(String) loadString;

  List<Disease>? _cache;

  JsonDiseaseRepository({required this.loadString});

  @override
  Future<List<Disease>> getAllDiseases() async {
    if (_cache != null) {
      return _cache!;
    }

    final content = await loadString('assets/data/diseases.json');

    final decoded = jsonDecode(content);

    if (decoded is! List) {
      throw const FormatException('Hastalık verisi liste biçiminde olmalıdır.');
    }

    final List<Disease> diseases = [];
    final Set<String> ids = {};

    for (final item in decoded) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Geçersiz hastalık kaydı.');
      }

      final disease = Disease(
        id: item['id'] as String,
        name: item['name'] as String,
        category: item['category'] as String,
        description: item['description'] as String,
        features: List<String>.from(item['features'] as List),
        source: item['source'] as String,
        sourceUrl: item['sourceUrl'] as String,
      );

      if (!ids.add(disease.id)) {
        throw FormatException('Tekrarlanan hastalık kimliği: ${disease.id}');
      }

      diseases.add(disease);
    }

    _cache = List<Disease>.unmodifiable(diseases);

    return _cache!;
  }
}
