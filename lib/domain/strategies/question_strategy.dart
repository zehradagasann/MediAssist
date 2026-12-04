import '../entities/question.dart';

abstract class QuestionStrategy {
  List<Question> generateQuestions();
}
