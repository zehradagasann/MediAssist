import '../entities/complaint_type.dart';
import 'additional_diagnosis_catalog.dart';

class TrainingCase {
  final String title;
  final String description;
  final ComplaintType type;
  final Map<String, String> answers;
  final List<String> choices;
  final String expectedChoice;

  TrainingCase({
    required this.title,
    required this.description,
    required this.type,
    required Map<String, String> answers,
    required List<String> choices,
    required this.expectedChoice,
  }) : answers = Map.unmodifiable(answers),
       choices = List.unmodifiable(choices);
}

class TrainingCaseCatalog {
  static const reviewChoice = 'Eşleştirmeyi durdur ve incele';

  static Map<String, String> _fixture(
    ComplaintType type,
    Map<String, String> overrides,
  ) {
    final profile = AdditionalDiagnosisCatalog.forType(type)!;
    return {
      for (final question in profile.questions) question.id: 'Hayır',
      if (type == ComplaintType.cough) 'cough_3': 'Hayır',
      ...overrides,
    };
  }

  static List<TrainingCase> get cases => [
    TrainingCase(
      title: 'Vaka 1 • Baş ağrısı',
      description: 'Kurgusal senaryoda ağrı tek taraflı ve zonklayıcıdır. Ataklar 4–72 saat sürer. Bulantı ve ışık/ses hassasiyeti vardır; hareketle ağrı artar. Ani başlangıç, birleşik uyarı bulgusu ve göz çevresi belirtileri bildirilmemiştir.',
      type: ComplaintType.headache,
      answers: {
        'headache_1': 'Birkaç gün önce',
        'headache_2': 'Hayır',
        'headache_3': 'Tek taraflı',
        'headache_4': 'Evet',
        'headache_alert': 'Hayır',
        'headache_character': 'Zonklayıcı',
        'headache_duration': '4-72 saat',
        'headache_sensitivity': 'Evet',
        'headache_activity': 'Evet',
        'headache_eye': 'Hayır',
      },
      choices: [
        'Migren',
        'Gerilim tipi baş ağrısı',
        'Küme tipi baş ağrısı',
        reviewChoice,
      ],
      expectedChoice: 'Migren',
    ),
    TrainingCase(
      title: 'Vaka 2 • Karın ağrısı',
      description: 'Kurgusal senaryoda yeni başlayan ishal ve kusma vardır. Üst karın bölgesi ağrısı, mide yanması ve dört haftayı aşan yakınma bildirilmemiştir. Tanımlı birleşik uyarı sorusunun cevabı Hayır olarak verilmiştir.',
      type: ComplaintType.abdominalPain,
      answers: _fixture(ComplaintType.abdominalPain, {
        'abd_diarrhea': 'Evet',
        'abd_vomiting': 'Evet',
      }),
      choices: ['Dispepsi', 'Akut gastroenterit', reviewChoice],
      expectedChoice: 'Akut gastroenterit',
    ),
    TrainingCase(
      title: 'Vaka 3 • Öksürük',
      description: 'Kurgusal senaryoda hırıltılı solunum, gece veya sabah artan öksürük ve tekrarlayan ataklar bildirilmiştir. Yeni başlayan öksürük, burun belirtileri, nefes darlığı ve birleşik uyarı bulgusu bildirilmemiştir.',
      type: ComplaintType.cough,
      answers: _fixture(ComplaintType.cough, {
        'resp_wheeze': 'Evet',
        'resp_night': 'Evet',
        'resp_recurrent': 'Evet',
      }),
      choices: ['Viral üst solunum yolu enfeksiyonu', 'Astım', reviewChoice],
      expectedChoice: 'Astım',
    ),
    TrainingCase(
      title: 'Vaka 4 • Boğaz ağrısı',
      description: 'Kurgusal senaryoda boğaz ağrısı ile öksürük ve burun akıntısı vardır. Ateş, eksüda, hassas boyun lenf düğümleri ve birleşik uyarı bulgusu bildirilmemiştir.',
      type: ComplaintType.soreThroat,
      answers: _fixture(ComplaintType.soreThroat, {'phar_viral': 'Evet'}),
      choices: ['Viral farenjit', 'Streptokokal farenjit', reviewChoice],
      expectedChoice: 'Viral farenjit',
    ),
    TrainingCase(
      title: 'Vaka 5 • Ateş',
      description: 'Kurgusal senaryoda 38 derece üzeri ölçüm, öksürük, kas ağrısı ve ani belirti başlangıcı vardır. İshal, kusma ve birleşik uyarı bulgusu bildirilmemiştir.',
      type: ComplaintType.fever,
      answers: _fixture(ComplaintType.fever, {
        'temp_measured': 'Evet',
        'temp_cough': 'Evet',
        'temp_aches': 'Evet',
        'temp_sudden': 'Evet',
      }),
      choices: ['Akut gastroenterit', 'İnfluenza', reviewChoice],
      expectedChoice: 'İnfluenza',
    ),
    TrainingCase(
      title: 'Vaka 6 • Uyarı kontrolü',
      description: 'Kurgusal baş ağrısı senaryosunda ani başlangıç bildirilmiştir. Bu alıştırmada uygulamanın uyarı kontrolü test edilir; diğer sorular tamamlanmamıştır.',
      type: ComplaintType.headache,
      answers: {'headache_2': 'Evet'},
      choices: ['Migren', 'Gerilim tipi baş ağrısı', reviewChoice],
      expectedChoice: reviewChoice,
    ),
  ];
}
