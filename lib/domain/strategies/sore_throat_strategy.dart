import '../entities/question.dart';
import 'question_strategy.dart';

class SoreThroatStrategy implements QuestionStrategy {
  @override
  List<Question> generateQuestions() {
    return [
      Question(
        id: 'throat_1',
        text: 'Boğaz ağrısı ne zaman başladı?',
        options: ['Bugün', 'Birkaç gün önce', 'Daha uzun süre önce'],
      ),
      Question(
        id: 'throat_2',
        text: 'Yutkunma sırasında ağrı oluyor mu?',
        options: ['Evet', 'Hayır', 'Bilinmiyor'],
      ),
      Question(
        id: 'throat_3',
        text: 'Ateş şikâyeti var mı?',
        options: ['Evet', 'Hayır', 'Bilinmiyor'],
      ),
      Question(
        id: 'throat_4',
        text: 'Öksürük eşlik ediyor mu?',
        options: ['Evet', 'Hayır', 'Bilinmiyor'],
      ),
    ];
  }
}
