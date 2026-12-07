import '../entities/complaint_type.dart';
import '../entities/question.dart';

class EducationRule {
  final String name;
  final Map<String, String> expectedAnswers;

  const EducationRule({required this.name, required this.expectedAnswers});
}

class EducationProfile {
  final String alertId;
  final String source;
  final List<Question> questions;
  final List<EducationRule> rules;

  const EducationProfile({
    required this.alertId,
    required this.source,
    required this.questions,
    required this.rules,
  });
}

class AdditionalDiagnosisCatalog {
  AdditionalDiagnosisCatalog._();

  static Question _question(String id, String text) {
    return Question(
      id: id,
      text: text,
      options: const ['Evet', 'Hayır', 'Bilinmiyor'],
    );
  }

  static EducationProfile? forType(ComplaintType type) {
    switch (type) {
      case ComplaintType.headache:
        return null;

      case ComplaintType.abdominalPain:
        return _abdominalProfile();

      case ComplaintType.cough:
        return _coughProfile();

      case ComplaintType.soreThroat:
        return _throatProfile();

      case ComplaintType.fever:
        return _feverProfile();
    }
  }

  // KARIN AĞRISI
  static EducationProfile _abdominalProfile() {
    return EducationProfile(
      alertId: 'abd_alert',
      source: 'NICE CG184 ve CDC Norovirus',
      questions: [
        _question(
          'abd_alert',
          'Ani veya çok şiddetli ağrı, kanlı dışkı, '
              'kanlı kusma ya da bayılma var mı?',
        ),
        _question('abd_upper', 'Ağrı karnın üst bölgesinde mi?'),
        _question('abd_burning', 'Mide yanması veya reflü yakınması var mı?'),
        _question(
          'abd_weeks',
          'Yakınmalar dört hafta veya daha uzun '
              'süredir devam ediyor mu?',
        ),
        _question('abd_diarrhea', 'Yeni başlayan ishal var mı?'),
        _question('abd_vomiting', 'Kusma var mı?'),
      ],
      rules: const [
        EducationRule(
          name: 'Dispepsi',
          expectedAnswers: {
            'abd_upper': 'Evet',
            'abd_burning': 'Evet',
            'abd_weeks': 'Evet',
            'abd_diarrhea': 'Hayır',
          },
        ),
        EducationRule(
          name: 'Akut gastroenterit',
          expectedAnswers: {'abd_diarrhea': 'Evet', 'abd_vomiting': 'Evet'},
        ),
      ],
    );
  }

  // ÖKSÜRÜK
  static EducationProfile _coughProfile() {
    return EducationProfile(
      alertId: 'resp_alert',
      source: 'NICE NG245 ve CDC Adult Outpatient Care',
      questions: [
        _question(
          'resp_alert',
          'Şiddetli nefes darlığı, göğüs ağrısı, '
              'morarma veya kanlı balgam var mı?',
        ),
        _question('resp_recent', 'Öksürük yakın zamanda mı başladı?'),
        _question(
          'resp_nasal',
          'Burun akıntısı veya burun tıkanıklığı var mı?',
        ),
        _question('resp_wheeze', 'Hırıltılı solunum var mı?'),
        _question(
          'resp_night',
          'Öksürük geceleri veya sabah erken '
              'saatlerde artıyor mu?',
        ),
        _question(
          'resp_recurrent',
          'Benzer belirtiler tekrarlayan '
              'ataklar şeklinde görülüyor mu?',
        ),
      ],
      rules: const [
        EducationRule(
          name: 'Viral üst solunum yolu enfeksiyonu',
          expectedAnswers: {
            'resp_recent': 'Evet',
            'resp_nasal': 'Evet',
            'resp_wheeze': 'Hayır',
          },
        ),
        EducationRule(
          name: 'Astım',
          expectedAnswers: {
            'resp_wheeze': 'Evet',
            'resp_night': 'Evet',
            'resp_recurrent': 'Evet',
          },
        ),
      ],
    );
  }

  // BOĞAZ AĞRISI
  static EducationProfile _throatProfile() {
    return EducationProfile(
      alertId: 'phar_alert',
      source: 'CDC Group A Streptococcal Pharyngitis',
      questions: [
        _question(
          'phar_alert',
          'Nefes alma güçlüğü veya tükürüğü '
              'yutamama durumu var mı?',
        ),
        _question('phar_fever', 'Ateş var mı?'),
        _question(
          'phar_viral',
          'Öksürük, burun akıntısı veya '
              'ses kısıklığı var mı?',
        ),
        _question('phar_exudate', 'Muayenede bademciklerde eksüda görüldü mü?'),
        _question(
          'phar_nodes',
          'Boynun ön kısmındaki lenf düğümlerinde '
              'hassasiyet var mı?',
        ),
      ],
      rules: const [
        EducationRule(
          name: 'Viral farenjit',
          expectedAnswers: {'phar_viral': 'Evet'},
        ),
        EducationRule(
          name: 'Streptokokal farenjit',
          expectedAnswers: {
            'phar_fever': 'Evet',
            'phar_viral': 'Hayır',
            'phar_exudate': 'Evet',
            'phar_nodes': 'Evet',
          },
        ),
      ],
    );
  }

  // ATEŞ
  static EducationProfile _feverProfile() {
    return EducationProfile(
      alertId: 'temp_alert',
      source: 'CDC Influenza ve Norovirus',
      questions: [
        _question(
          'temp_alert',
          'Bilinç değişikliği, şiddetli nefes darlığı, '
              'ense sertliği veya belirgin sıvı kaybı var mı?',
        ),
        _question(
          'temp_measured',
          'Vücut sıcaklığı 38 derece veya '
              'üzerinde ölçüldü mü?',
        ),
        _question('temp_cough', 'Öksürük var mı?'),
        _question('temp_aches', 'Kas veya vücut ağrısı var mı?'),
        _question('temp_sudden', 'Belirtiler aniden mi başladı?'),
        _question('temp_diarrhea', 'Yeni başlayan ishal var mı?'),
        _question('temp_vomiting', 'Kusma var mı?'),
      ],
      rules: const [
        EducationRule(
          name: 'İnfluenza',
          expectedAnswers: {
            'temp_measured': 'Evet',
            'temp_cough': 'Evet',
            'temp_aches': 'Evet',
            'temp_sudden': 'Evet',
          },
        ),
        EducationRule(
          name: 'Akut gastroenterit',
          expectedAnswers: {
            'temp_measured': 'Evet',
            'temp_diarrhea': 'Evet',
            'temp_vomiting': 'Evet',
          },
        ),
      ],
    );
  }
}
