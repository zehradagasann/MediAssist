import '../entities/question.dart';
import '../entities/assessment_result.dart';
import 'assessment_handler.dart';

class UnknownAnswerHandler extends AssessmentHandler {
  const UnknownAnswerHandler({super.next});

  @override
  List<AssessmentNotice> check({
    required List<Question> questions,
    required Map<String, String> answers,
  }) {
    final List<AssessmentNotice> notices = [];

    for (final question in questions) {
      if (answers[question.id] == 'Bilinmiyor') {
        notices.add(
          AssessmentNotice(
            type: AssessmentNoticeType.uncertainAnswer,
            title: 'Belirsiz cevap',
            message: question.text,
          ),
        );
      }
    }

    return notices;
  }
}
