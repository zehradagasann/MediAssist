import '../entities/question.dart';
import 'question_strategy.dart';

class CoughStrategy implements QuestionStrategy {
  @override
  List<Question> generateQuestions() {
    return [
      Question(
        id: 'cough_1',
        text: 'Öksürük ne zamandır devam ediyor?',
        options: ['Bir haftadan kısa', '1-3 hafta', '3 haftadan uzun'],
      ),
      Question(
        id: 'cough_2',
        text: 'Öksürüğün türü nedir?',
        options: ['Kuru', 'Balgamlı', 'Bilinmiyor'],
      ),
      Question(
        id: 'cough_3',
        text: 'Nefes darlığı eşlik ediyor mu?',
        options: ['Evet', 'Hayır', 'Bilinmiyor'],
      ),
      Question(
        id: 'cough_4',
        text: 'Ateş şikâyeti var mı?',
        options: ['Evet', 'Hayır', 'Bilinmiyor'],
      ),
    ];
  }
}
