import '../entities/question.dart';
import '../entities/assessment_result.dart';
import 'assessment_handler.dart';

class ReviewPromptHandler extends AssessmentHandler {
  const ReviewPromptHandler({super.next});

  static const Set<String> reviewQuestionIds = {
    'headache_2',
    'abdominal_3',
    'cough_3',
    'throat_2',
    'fever_2',
  };

  @override
  List<AssessmentNotice> check({
    required List<Question> questions,
    required Map<String, String> answers,
  }) {
    final List<AssessmentNotice> notices = [];

    for (final question in questions) {
      if (reviewQuestionIds.contains(question.id) &&
          answers[question.id] == 'Evet') {
        notices.add(
          AssessmentNotice(
            type: AssessmentNoticeType.reviewPrompt,
            title: 'Ek değerlendirme hatırlatması',
            message:
                '"${question.text}" sorusuna Evet cevabı verildi. '
                'Bu cevap için eğitim senaryosundaki '
                'ek inceleme kuralı tetiklendi.',
          ),
        );
      }
    }

    return notices;
  }
}
