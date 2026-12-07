import '../entities/question.dart';
import '../entities/assessment_result.dart';
import 'assessment_handler.dart';

class RequiredAnswerHandler extends AssessmentHandler {
  const RequiredAnswerHandler({super.next});

  @override
  List<AssessmentNotice> check({
    required List<Question> questions,
    required Map<String, String> answers,
  }) {
    final List<AssessmentNotice> notices = [];

    for (final question in questions) {
      if (question.isRequired && !answers.containsKey(question.id)) {
        notices.add(
          AssessmentNotice(
            type: AssessmentNoticeType.missingInformation,
            title: 'Eksik bilgi',
            message: question.text,
          ),
        );
      }
    }

    return notices;
  }
}
