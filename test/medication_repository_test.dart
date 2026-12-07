import 'package:flutter_test/flutter_test.dart';

import 'package:medi_assist/data/repositories/json_medication_repository.dart';

void main() {
  const sampleJson = '''
  [
    {
      "id": "paracetamol",
      "name": "Parasetamol",
      "category": "Analjezik",
      "description": "Örnek eğitim kaydı.",
      "warnings": ["Alerji kontrolü"],
      "source": "NHS",
      "sourceUrl": "https://www.nhs.uk/medicines/"
    }
  ]
  ''';

  group('Medication Repository Tests', () {
    test('JSON ilaç verisi okunabilmeli', () async {
      final repository = JsonMedicationRepository(
        loadString: (_) async => sampleJson,
      );

      final medications = await repository.getAllMedications();

      expect(medications.length, 1);
      expect(medications.first.name, 'Parasetamol');
    });

    test('Güvenlik bilgileri okunabilmeli', () async {
      final repository = JsonMedicationRepository(
        loadString: (_) async => sampleJson,
      );

      final medications = await repository.getAllMedications();

      expect(medications.first.warnings, contains('Alerji kontrolü'));
    });

    test('Cache tekrar okumayı önlemeli', () async {
      int loadCount = 0;

      final repository = JsonMedicationRepository(
        loadString: (_) async {
          loadCount++;
          return sampleJson;
        },
      );

      await repository.getAllMedications();
      await repository.getAllMedications();

      expect(loadCount, 1);
    });

    test('Geçersiz JSON reddedilmeli', () async {
      final repository = JsonMedicationRepository(
        loadString: (_) async => '{}',
      );

      await expectLater(
        repository.getAllMedications(),
        throwsA(isA<FormatException>()),
      );
    });

    test('Boş ilaç listesi yönetilmeli', () async {
      final repository = JsonMedicationRepository(
        loadString: (_) async => '[]',
      );

      final result = await repository.getAllMedications();

      expect(result, isEmpty);
    });

    test('İlaç listesi değiştirilememeli', () async {
      final repository = JsonMedicationRepository(
        loadString: (_) async => sampleJson,
      );

      final result = await repository.getAllMedications();

      expect(() => result.clear(), throwsUnsupportedError);
    });
  });
}
