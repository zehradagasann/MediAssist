import '../entities/complaint_type.dart';
import '../entities/diagnosis_result.dart';
import 'additional_diagnosis_engine.dart';

class DiagnosisEngine {
  const DiagnosisEngine();

  DiagnosisResult evaluate({
    required ComplaintType complaintType,
    required Map<String, String> answers,
  }) {
    switch (complaintType) {
      case ComplaintType.headache:
        return _evaluateHeadache(answers);

      default:
        return const AdditionalDiagnosisEngine().evaluate(
          complaintType: complaintType,
          answers: answers,
        );
    }
  }

  DiagnosisResult _evaluateHeadache(Map<String, String> answers) {
    final List<DiagnosisCandidate> candidates = [];

    // Örnek güvenlik kontrolü.
    // Bu kontrol bütün klinik riskleri kapsamaz.
    if (answers['headache_2'] == 'Evet' ||
        answers['headache_alert'] == 'Evet') {
      return DiagnosisResult(
        status: DiagnosisStatus.reviewRequired,
        candidates: [],
        message:
            'Öncelikli hekim değerlendirmesi gerektiren '
            'bir özellik bildirildi. Eğitim amaçlı tanı '
            'eşleştirmesi durduruldu.',
      );
    }

    // Güvenlik soruları belirsizse eşleştirme yapma.
    if (answers['headache_2'] != 'Hayır' ||
        answers['headache_alert'] != 'Hayır') {
      return DiagnosisResult(
        status: DiagnosisStatus.insufficientInformation,
        candidates: [],
        message: 'Ön değerlendirme bilgileri yetersiz.',
      );
    }

    const requiredIds = [
      'headache_3',
      'headache_4',
      'headache_character',
      'headache_duration',
      'headache_sensitivity',
      'headache_activity',
      'headache_eye',
    ];

    final hasMissingAnswer = requiredIds.any(
      (id) => answers[id] == null || answers[id] == 'Bilinmiyor',
    );

    if (hasMissingAnswer) {
      return DiagnosisResult(
        status: DiagnosisStatus.insufficientInformation,
        candidates: [],
        message:
            'Tanı örüntülerini karşılaştırmak için '
            'yeterli bilgi bulunmuyor.',
      );
    }

    final location = answers['headache_3'];
    final nausea = answers['headache_4'];
    final character = answers['headache_character'];
    final duration = answers['headache_duration'];
    final sensitivity = answers['headache_sensitivity'];
    final activity = answers['headache_activity'];
    final eyeSymptoms = answers['headache_eye'];

    // 1. Migren eğitim örüntüsü
    if (character == 'Zonklayıcı' &&
        duration == '4-72 saat' &&
        activity == 'Evet' &&
        (nausea == 'Evet' || sensitivity == 'Evet')) {
      candidates.add(
        DiagnosisCandidate(
          name: 'Migren',
          reasons: [
            'Zonklayıcı ağrı',
            '4-72 saat süren atak',
            'Hareketle artan ağrı',
            if (nausea == 'Evet') 'Bulantının eşlik etmesi',
            if (sensitivity == 'Evet') 'Işık veya ses hassasiyeti',
            if (location == 'Tek taraflı') 'Tek taraflı ağrı',
          ],
        ),
      );
    }

    // 2. Gerilim tipi baş ağrısı eğitim örüntüsü
    if (character == 'Baskı veya sıkıştırma' &&
        nausea == 'Hayır' &&
        sensitivity == 'Hayır' &&
        activity == 'Hayır' &&
        eyeSymptoms == 'Hayır') {
      candidates.add(
        DiagnosisCandidate(
          name: 'Gerilim tipi baş ağrısı',
          reasons: [
            'Baskı veya sıkıştırma şeklinde ağrı',
            'Bulantı bildirilmemesi',
            'Işık veya ses hassasiyeti bildirilmemesi',
            'Hareketle ağrının artmaması',
          ],
        ),
      );
    }

    // 3. Küme tipi baş ağrısı eğitim örüntüsü
    if (location == 'Tek taraflı' &&
        duration == '15-180 dakika' &&
        eyeSymptoms == 'Evet') {
      candidates.add(
        DiagnosisCandidate(
          name: 'Küme tipi baş ağrısı',
          reasons: [
            'Tek taraflı ağrı',
            '15-180 dakika süren atak',
            'Göz çevresinde şiddetli ağrı ve '
                'eşlik eden göz veya burun belirtileri',
          ],
        ),
      );
    }

    if (candidates.isEmpty) {
      return DiagnosisResult(
        status: DiagnosisStatus.noMatch,
        candidates: [],
        message:
            'Tanımlı eğitim örüntüleriyle eşleşme '
            'bulunamadı. Bu sonuç herhangi bir hastalığı '
            'dışlamaz.',
      );
    }

    return DiagnosisResult(
      status: DiagnosisStatus.matched,
      candidates: candidates,
      message:
          'Verilen cevaplarla eşleşen eğitim amaçlı '
          'tanı örüntüleri bulundu. Kesin tanı değildir.',
    );
  }
}
