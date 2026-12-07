import '../entities/complaint_type.dart';
import '../entities/diagnosis_result.dart';
import '../rules/additional_diagnosis_catalog.dart';

class AdditionalDiagnosisEngine {
  const AdditionalDiagnosisEngine();

  DiagnosisResult evaluate({
    required ComplaintType complaintType,
    required Map<String, String> answers,
  }) {
    final profile = AdditionalDiagnosisCatalog.forType(complaintType);

    if (profile == null) {
      return DiagnosisResult(
        status: DiagnosisStatus.notSupported,
        candidates: [],
        message: 'Bu kategori bu motor tarafından desteklenmiyor.',
      );
    }

    // Örnek güvenlik kontrolü.
    if (answers[profile.alertId] == 'Evet' ||
        (complaintType == ComplaintType.cough &&
            answers['cough_3'] == 'Evet')) {
      return DiagnosisResult(
        status: DiagnosisStatus.reviewRequired,
        candidates: [],
        message:
            'Öncelikli hekim değerlendirmesi gerektiren '
            'bir özellik bildirildi. Eğitim eşleştirmesi durduruldu.',
      );
    }

    if (answers[profile.alertId] != 'Hayır' ||
        (complaintType == ComplaintType.cough &&
            answers['cough_3'] != 'Hayır')) {
      return DiagnosisResult(
        status: DiagnosisStatus.insufficientInformation,
        candidates: [],
        message: 'Ön değerlendirme bilgileri yetersiz.',
      );
    }

    // Eksik, belirsiz ve geçersiz cevapları kontrol et.
    for (final question in profile.questions) {
      final answer = answers[question.id];

      if (answer == null ||
          answer == 'Bilinmiyor' ||
          !question.options.contains(answer)) {
        return DiagnosisResult(
          status: DiagnosisStatus.insufficientInformation,
          candidates: [],
          message:
              'Tanı eşleştirmesi için ek bilgi gerekiyor: '
              '${question.text}',
        );
      }
    }

    final List<DiagnosisCandidate> candidates = [];

    // Her hastalığın kurallarını kontrol et.
    for (final rule in profile.rules) {
      final isMatch = rule.expectedAnswers.entries.every(
        (entry) => answers[entry.key] == entry.value,
      );

      if (!isMatch) {
        continue;
      }

      final List<String> reasons = [];

      for (final entry in rule.expectedAnswers.entries) {
        final question = profile.questions.firstWhere((q) => q.id == entry.key);

        reasons.add('${question.text} — ${entry.value}');
      }

      candidates.add(DiagnosisCandidate(name: rule.name, reasons: reasons));
    }

    if (candidates.isEmpty) {
      return DiagnosisResult(
        status: DiagnosisStatus.noMatch,
        candidates: [],
        message:
            'Tanımlı eğitim örüntüleriyle eşleşme '
            'bulunamadı. Bu sonuç herhangi bir hastalığı dışlamaz.',
      );
    }

    return DiagnosisResult(
      status: DiagnosisStatus.matched,
      candidates: candidates,
      message:
          'Eğitim amaçlı tanı adayları bulundu. '
          'Muayene ve gerektiğinde doğrulayıcı testler gereklidir.',
    );
  }
}
