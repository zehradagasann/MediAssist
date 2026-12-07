import '../entities/question.dart';
import 'question_strategy.dart';

class HeadacheStrategy implements QuestionStrategy {
  @override
  List<Question> generateQuestions() {
    return [
      Question(
        id: 'headache_1',
        text: 'Baş ağrısı ne zaman başladı?',
        options: ['Bugün', 'Birkaç gün önce', 'Bir haftadan uzun süre önce'],
      ),

      Question(
        id: 'headache_2',
        text: 'Ağrı aniden mi başladı?',
        options: ['Evet', 'Hayır', 'Bilinmiyor'],
      ),

      Question(
        id: 'headache_3',
        text: 'Ağrı başın hangi bölgesinde?',
        options: ['Ön bölge', 'Arka bölge', 'Tek taraflı', 'Tüm baş'],
      ),

      Question(
        id: 'headache_4',
        text: 'Ağrıya bulantı eşlik ediyor mu?',
        options: ['Evet', 'Hayır', 'Bilinmiyor'],
      ),
    ];
  }
}
