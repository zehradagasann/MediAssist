import '../entities/question.dart';
import 'question_strategy.dart';

class AbdominalPainStrategy implements QuestionStrategy {
  @override
  List<Question> generateQuestions() {
    return [
      Question(
        id: 'abdominal_1',
        text: 'Ağrı ne zaman başladı?',
        options: ['Bugün', 'Birkaç gün önce', 'Daha uzun süre önce'],
      ),
      Question(
        id: 'abdominal_2',
        text: 'Ağrı hangi bölgede hissediliyor?',
        options: [
          'Üst karın',
          'Alt karın',
          'Sağ taraf',
          'Sol taraf',
          'Tüm karın',
        ],
      ),
      Question(
        id: 'abdominal_3',
        text: 'Bulantı veya kusma var mı?',
        options: ['Evet', 'Hayır', 'Bilinmiyor'],
      ),
      Question(
        id: 'abdominal_4',
        text: 'Ağrı sürekli mi, aralıklı mı?',
        options: ['Sürekli', 'Aralıklı', 'Bilinmiyor'],
      ),
    ];
  }
}
