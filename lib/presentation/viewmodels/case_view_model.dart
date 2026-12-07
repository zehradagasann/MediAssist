import 'package:flutter/foundation.dart';

import '../../domain/entities/question.dart';
import '../../domain/strategies/question_strategy.dart';
import '../../domain/rules/conditional_question_engine.dart';
import '../../domain/entities/assessment_result.dart';
import '../../domain/usecases/evaluate_case_usecase.dart';

class CaseViewModel extends ChangeNotifier {
  final List<Question> _baseQuestions;

  final ConditionalQuestionEngine _questionEngine;

  List<Question> _questions = [];

  final Map<String, String> _answers = {};

  int _currentIndex = 0;

  // Constructor
  CaseViewModel({
    required QuestionStrategy strategy,
    this._questionEngine = const ConditionalQuestionEngine(),
  }) : _baseQuestions = List<Question>.unmodifiable(
         strategy.generateQuestions(),
       ) {
    if (_baseQuestions.isEmpty) {
      throw ArgumentError('Soru listesi boş olamaz.');
    }

    _questions = _baseQuestions;
  }

  // GETTER METOTLARI

  List<Question> get questions => _questions;

  Map<String, String> get answers => Map.unmodifiable(_answers);

  int get currentIndex => _currentIndex;

  int get totalQuestions => _questions.length;

  int get answeredCount => _answers.length;
  AssessmentResult get assessment {
    return const EvaluateCaseUseCase().call(
      questions: _questions,
      answers: _answers,
    );
  }

  bool get isCompleted => _currentIndex >= _questions.length;

  double get progress => _currentIndex / _questions.length;

  Question? get currentQuestion {
    if (isCompleted) {
      return null;
    }

    return _questions[_currentIndex];
  }

  String? get selectedAnswer {
    final question = currentQuestion;

    if (question == null) {
      return null;
    }

    return _answers[question.id];
  }

  bool get canGoNext {
    final question = currentQuestion;

    if (question == null) {
      return false;
    }

    return !question.isRequired || _answers.containsKey(question.id);
  }

  // Cevap seçme işlemi
  void selectAnswer(String answer) {
    final question = currentQuestion;

    if (question == null) {
      return;
    }

    if (!question.options.contains(answer)) {
      throw ArgumentError('Geçersiz cevap seçildi.');
    }

    _answers[question.id] = answer;

    _refreshQuestions(question.id);

    notifyListeners();
  }

  // Dinamik soru listesini günceller.
  void _refreshQuestions(String activeQuestionId) {
    _questions = _questionEngine.buildQuestions(
      baseQuestions: _baseQuestions,
      answers: _answers,
    );

    final validIds = _questions.map((question) => question.id).toSet();

    // Kaldırılan soruların cevaplarını temizler.
    _answers.removeWhere((id, answer) => !validIds.contains(id));

    final updatedIndex = _questions.indexWhere(
      (question) => question.id == activeQuestionId,
    );

    if (updatedIndex >= 0) {
      _currentIndex = updatedIndex;
    }
  }

  // Sonraki soruya geçer.
  void nextQuestion() {
    if (!canGoNext) {
      return;
    }

    _currentIndex++;

    notifyListeners();
  }

  // Önceki soruya döner.
  void previousQuestion() {
    if (_currentIndex > 0) {
      _currentIndex--;

      notifyListeners();
    }
  }

  // Vakayı sıfırlar.
  void resetCase() {
    _currentIndex = 0;

    _answers.clear();

    _questions = _baseQuestions;

    notifyListeners();
  }
}
