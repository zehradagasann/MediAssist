import 'dart:convert';

import '../../domain/entities/medication.dart';
import '../../domain/repositories/medication_repository.dart';

class JsonMedicationRepository implements MedicationRepository {
  final Future<String> Function(String) loadString;

  List<Medication>? _cache;

  JsonMedicationRepository({required this.loadString});

  @override
  Future<List<Medication>> getAllMedications() async {
    if (_cache != null) {
      return _cache!;
    }

    final content = await loadString('assets/data/medications.json');

    final decoded = jsonDecode(content);

    if (decoded is! List) {
      throw const FormatException('İlaç verisi liste biçiminde olmalıdır.');
    }

    final List<Medication> medications = [];
    final Set<String> ids = {};

    for (final item in decoded) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Geçersiz ilaç kaydı.');
      }

      final medication = Medication(
        id: item['id'] as String,
        name: item['name'] as String,
        category: item['category'] as String,
        description: item['description'] as String,
        warnings: List<String>.from(item['warnings'] as List),
        source: item['source'] as String,
        sourceUrl: item['sourceUrl'] as String,
      );

      if (!ids.add(medication.id)) {
        throw FormatException('Tekrarlanan ilaç kimliği: ${medication.id}');
      }

      medications.add(medication);
    }

    _cache = List<Medication>.unmodifiable(medications);

    return _cache!;
  }
}
