import '../entities/question.dart';

class ConditionalQuestionEngine {
  const ConditionalQuestionEngine();

  List<Question> buildQuestions({
    required List<Question> baseQuestions,
    required Map<String, String> answers,
  }) {
    final List<Question> result = [];

    for (final question in baseQuestions) {
      result.add(question);

      final answer = answers[question.id];

      final followUp = _createFollowUp(question.id, answer);

      if (followUp != null) {
        result.add(followUp);
      }
    }

    return List<Question>.unmodifiable(result);
  }

  Question? _createFollowUp(String questionId, String? answer) {
    if (answer != 'Evet') {
      return null;
    }

    switch (questionId) {
      case 'headache_2':
        return Question(
          id: 'headache_followup_1',
          text: 'Ağrı en yoğun seviyesine ne kadar sürede ulaştı?',
          options: [
            'Saniyeler içinde',
            'Dakikalar içinde',
            'Daha uzun sürede',
            'Bilinmiyor',
          ],
        );

      case 'abdominal_3':
        return Question(
          id: 'abdominal_followup_1',
          text: 'Bulantı veya kusma ne zaman başladı?',
          options: [
            'Ağrıdan önce',
            'Ağrıyla birlikte',
            'Ağrıdan sonra',
            'Bilinmiyor',
          ],
        );

      case 'cough_3':
        return Question(
          id: 'cough_followup_1',
          text: 'Nefes darlığı ne zaman başladı?',
          options: [
            'Bugün',
            'Birkaç gün önce',
            'Daha uzun süre önce',
            'Bilinmiyor',
          ],
        );

      case 'throat_2':
        return Question(
          id: 'throat_followup_1',
          text: 'Yutkunma sırasında ağrı ne zamandır var?',
          options: [
            'Bugün başladı',
            'Birkaç gündür',
            'Daha uzun süredir',
            'Bilinmiyor',
          ],
        );

      case 'fever_2':
        return Question(
          id: 'fever_followup_1',
          text: 'Vücut sıcaklığı hangi yöntemle ölçüldü?',
          options: [
            'Koltuk altından',
            'Kulaktan',
            'Ağızdan',
            'Diğer',
            'Bilinmiyor',
          ],
        );

      default:
        return null;
    }
  }
}
