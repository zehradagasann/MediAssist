import '../entities/question.dart';
import '../entities/assessment_result.dart';

import '../handlers/required_answer_handler.dart';
import '../handlers/unknown_answer_handler.dart';
import '../handlers/review_prompt_handler.dart';

class EvaluateCaseUseCase {
  const EvaluateCaseUseCase();

  AssessmentResult call({
    required List<Question> questions,
    required Map<String, String> answers,
  }) {
    const handler = RequiredAnswerHandler(
      next: UnknownAnswerHandler(next: ReviewPromptHandler()),
    );

    final notices = handler.handle(questions: questions, answers: answers);

    return AssessmentResult(notices: notices);
  }
}
