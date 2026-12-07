import 'package:flutter_test/flutter_test.dart';

import 'package:medi_assist/domain/entities/complaint_type.dart';
import 'package:medi_assist/domain/entities/diagnosis_result.dart';
import 'package:medi_assist/domain/engines/diagnosis_engine.dart';

void main() {
  const engine = DiagnosisEngine();

  late Map<String, String> answers;

  setUp(() {
    answers = {
      'headache_1': 'Bugün',
      'headache_2': 'Hayır',
      'headache_3': 'Tek taraflı',
      'headache_4': 'Evet',
      'headache_alert': 'Hayır',
      'headache_character': 'Zonklayıcı',
      'headache_duration': '4-72 saat',
      'headache_sensitivity': 'Evet',
      'headache_activity': 'Evet',
      'headache_eye': 'Hayır',
    };
  });

  DiagnosisResult evaluate() {
    return engine.evaluate(
      complaintType: ComplaintType.headache,
      answers: answers,
    );
  }

  group('Diagnosis Engine Tests', () {
    test('Migren eğitim örüntüsü eşleşmeli', () {
      final result = evaluate();

      expect(result.status, DiagnosisStatus.matched);

      expect(result.candidates.first.name, 'Migren');

      expect(result.candidates.first.reasons, isNotEmpty);
    });

    test('Gerilim tipi baş ağrısı eşleşmeli', () {
      answers['headache_character'] = 'Baskı veya sıkıştırma';

      answers['headache_4'] = 'Hayır';
      answers['headache_sensitivity'] = 'Hayır';
      answers['headache_activity'] = 'Hayır';
      answers['headache_3'] = 'Tüm baş';

      final result = evaluate();

      expect(result.candidates.first.name, 'Gerilim tipi baş ağrısı');
    });

    test('Küme tipi baş ağrısı eşleşmeli', () {
      answers['headache_duration'] = '15-180 dakika';
      answers['headache_eye'] = 'Evet';

      final result = evaluate();

      expect(result.candidates.first.name, 'Küme tipi baş ağrısı');
    });

    test('Ani başlangıç varsa eşleştirme durmalı', () {
      answers['headache_2'] = 'Evet';

      final result = evaluate();

      expect(result.status, DiagnosisStatus.reviewRequired);

      expect(result.candidates, isEmpty);
    });

    test('Uyarı belirtisi varsa aday üretilmemeli', () {
      answers['headache_alert'] = 'Evet';

      final result = evaluate();

      expect(result.status, DiagnosisStatus.reviewRequired);

      expect(result.candidates, isEmpty);
    });

    test('Eksik bilgiyle aday oluşturulmamalı', () {
      answers.remove('headache_character');

      final result = evaluate();

      expect(result.status, DiagnosisStatus.insufficientInformation);

      expect(result.candidates, isEmpty);
    });

    test('Belirsiz uyarı bilgisi eşleştirmeyi durdurmalı', () {
      answers['headache_alert'] = 'Bilinmiyor';

      final result = evaluate();

      expect(result.status, DiagnosisStatus.insufficientInformation);
    });

    test('Eşleşme yoksa rastgele aday üretilmemeli', () {
      answers['headache_character'] = 'Diğer';

      final result = evaluate();

      expect(result.status, DiagnosisStatus.noMatch);

      expect(result.candidates, isEmpty);
    });

    test('Öksürük kategorisinde eksik bilgi yönetilmeli', () {
      final result = engine.evaluate(
        complaintType: ComplaintType.cough,
        answers: {},
      );

      expect(result.status, DiagnosisStatus.insufficientInformation);
    });
  });
}
