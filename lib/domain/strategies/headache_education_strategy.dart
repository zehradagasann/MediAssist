import '../entities/question.dart';
import 'question_strategy.dart';

class HeadacheEducationStrategy implements QuestionStrategy {
  final QuestionStrategy baseStrategy;

  const HeadacheEducationStrategy(this.baseStrategy);

  @override
  List<Question> generateQuestions() {
    return [
      ...baseStrategy.generateQuestions(),

      Question(
        id: 'headache_alert',
        text:
            'Yeni güç kaybı, konuşma bozukluğu, bilinç '
            'değişikliği, ateşle kötüleşen ağrı veya '
            'yakın zamanda kafa travması var mı?',
        options: ['Evet', 'Hayır', 'Bilinmiyor'],
      ),

      Question(
        id: 'headache_character',
        text: 'Ağrının karakteri nasıl?',
        options: ['Zonklayıcı', 'Baskı veya sıkıştırma', 'Diğer', 'Bilinmiyor'],
      ),

      Question(
        id: 'headache_duration',
        text: 'Bir baş ağrısı atağı ne kadar sürüyor?',
        options: [
          '15 dakikadan kısa',
          '15-180 dakika',
          '3-4 saat arası',
          '4-72 saat',
          '72 saatten uzun',
          'Bilinmiyor',
        ],
      ),

      Question(
        id: 'headache_sensitivity',
        text: 'Işık veya sese karşı hassasiyet var mı?',
        options: ['Evet', 'Hayır', 'Bilinmiyor'],
      ),

      Question(
        id: 'headache_activity',
        text: 'Yürümek gibi günlük hareketlerle ağrı artıyor mu?',
        options: ['Evet', 'Hayır', 'Bilinmiyor'],
      ),

      Question(
        id: 'headache_eye',
        text:
            'Tek göz çevresinde çok şiddetli ağrı ile '
            'aynı tarafta göz yaşarması veya burun akıntısı '
            'birlikte görülüyor mu?',
        options: ['Evet', 'Hayır', 'Bilinmiyor'],
      ),
    ];
  }
}
