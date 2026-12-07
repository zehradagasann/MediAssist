import 'package:flutter_test/flutter_test.dart';

import 'package:medi_assist/data/repositories/json_disease_repository.dart';

void main() {
  const sampleJson = '''
  [
    {
      "id": "migraine",
      "name": "Migren",
      "category": "Baş ağrısı",
      "description": "Örnek eğitim kaydı.",
      "features": ["Baş ağrısı", "Bulantı"],
      "source": "NICE CG150",
      "sourceUrl": "https://www.nice.org.uk/guidance/cg150"
    }
  ]
  ''';

  group('Disease Repository Tests', () {
    test('JSON verisi okunabilmeli', () async {
      final repository = JsonDiseaseRepository(
        loadString: (_) async => sampleJson,
      );

      final diseases = await repository.getAllDiseases();

      expect(diseases.length, 1);
      expect(diseases.first.name, 'Migren');
    });

    test('Hastalık özellikleri okunabilmeli', () async {
      final repository = JsonDiseaseRepository(
        loadString: (_) async => sampleJson,
      );

      final diseases = await repository.getAllDiseases();

      expect(diseases.first.features, contains('Bulantı'));

      expect(diseases.first.features.length, 2);
    });

    test('Cache sayesinde JSON tekrar okunmamalı', () async {
      int loadCount = 0;

      final repository = JsonDiseaseRepository(
        loadString: (_) async {
          loadCount++;
          return sampleJson;
        },
      );

      await repository.getAllDiseases();
      await repository.getAllDiseases();

      expect(loadCount, 1);
    });

    test('Geçersiz JSON hata oluşturmalı', () async {
      final repository = JsonDiseaseRepository(
        loadString: (_) async => 'gecersiz json',
      );

      await expectLater(
        repository.getAllDiseases(),
        throwsA(isA<FormatException>()),
      );
    });

    test('Boş JSON listesi yönetilebilmeli', () async {
      final repository = JsonDiseaseRepository(loadString: (_) async => '[]');

      final diseases = await repository.getAllDiseases();

      expect(diseases, isEmpty);
    });

    test('Yanlış JSON yapısı reddedilmeli', () async {
      final repository = JsonDiseaseRepository(loadString: (_) async => '{}');

      await expectLater(
        repository.getAllDiseases(),
        throwsA(isA<FormatException>()),
      );
    });

    test('Hastalık listesi değiştirilememeli', () async {
      final repository = JsonDiseaseRepository(
        loadString: (_) async => sampleJson,
      );

      final diseases = await repository.getAllDiseases();

      expect(() => diseases.clear(), throwsUnsupportedError);
    });
  });
}
