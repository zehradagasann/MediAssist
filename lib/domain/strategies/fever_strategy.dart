import '../entities/question.dart';
import 'question_strategy.dart';

class FeverStrategy implements QuestionStrategy {
  @override
  List<Question> generateQuestions() {
    return [
      Question(
        id: 'fever_1',
        text: 'Ateş ne zamandır devam ediyor?',
        options: ['Bugün başladı', '1-3 gündür', '3 günden uzun süredir'],
      ),
      Question(
        id: 'fever_2',
        text: 'Vücut sıcaklığı ölçüldü mü?',
        options: ['Evet', 'Hayır', 'Bilinmiyor'],
      ),
      Question(
        id: 'fever_3',
        text: 'Titreme eşlik ediyor mu?',
        options: ['Evet', 'Hayır', 'Bilinmiyor'],
      ),
      Question(
        id: 'fever_4',
        text: 'Başka bir şikâyet var mı?',
        options: [
          'Öksürük',
          'Baş ağrısı',
          'Karın ağrısı',
          'Boğaz ağrısı',
          'Diğer',
          'Yok',
        ],
      ),
    ];
  }
}
