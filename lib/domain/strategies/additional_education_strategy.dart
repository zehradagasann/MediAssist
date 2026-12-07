import '../entities/question.dart';
import '../rules/additional_diagnosis_catalog.dart';
import 'question_strategy.dart';

class AdditionalEducationStrategy implements QuestionStrategy {
  final QuestionStrategy baseStrategy;
  final EducationProfile profile;

  const AdditionalEducationStrategy(this.baseStrategy, this.profile);

  @override
  List<Question> generateQuestions() {
    return [
      ...profile.questions.where((question) => question.id == profile.alertId),

      ...baseStrategy.generateQuestions(),

      ...profile.questions.where((question) => question.id != profile.alertId),
    ];
  }
}
