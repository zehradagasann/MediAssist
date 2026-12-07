import '../entities/question.dart';
import '../entities/assessment_result.dart';

abstract class AssessmentHandler {
  final AssessmentHandler? next;

  const AssessmentHandler({this.next});

  List<AssessmentNotice> handle({
    required List<Question> questions,
    required Map<String, String> answers,
  }) {
    final currentNotices = check(questions: questions, answers: answers);

    final nextNotices =
        next?.handle(questions: questions, answers: answers) ??
        <AssessmentNotice>[];

    return [...currentNotices, ...nextNotices];
  }

  List<AssessmentNotice> check({
    required List<Question> questions,
    required Map<String, String> answers,
  });
}
