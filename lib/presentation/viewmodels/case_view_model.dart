import 'package:flutter/foundation.dart';

import '../../domain/entities/question.dart';
import '../../domain/strategies/question_strategy.dart';

/// Eğitim vakasının soru ve cevap durumunu yönetir.
class CaseViewModel extends ChangeNotifier {
  // Soru listesi
  final List<Question> _questions;

  // Kullanıcının cevapları
  final Map<String, String> _answers = {};

  // Aktif sorunun indeksi
  int _currentIndex = 0;

  // Constructor
  CaseViewModel({required QuestionStrategy strategy})
    : _questions = List<Question>.unmodifiable(strategy.generateQuestions()) {
    if (_questions.isEmpty) {
      throw ArgumentError('Soru listesi boş olamaz.');
    }
  }

  // Getter metotları
  List<Question> get questions => _questions;

  Map<String, String> get answers => Map.unmodifiable(_answers);

  int get currentIndex => _currentIndex;

  int get totalQuestions => _questions.length;

  bool get isCompleted => _currentIndex >= _questions.length;

  // Aktif soruyu döndürür.
  Question? get currentQuestion {
    if (isCompleted) {
      return null;
    }

    return _questions[_currentIndex];
  }

  // Aktif sorunun seçilmiş cevabı
  String? get selectedAnswer {
    final question = currentQuestion;

    if (question == null) {
      return null;
    }

    return _answers[question.id];
  }

  // İlerleme oranı
  double get progress => _currentIndex / _questions.length;

  // Sonraki soruya geçilebilir mi?
  bool get canGoNext {
    final question = currentQuestion;

    if (question == null) {
      return false;
    }

    return !question.isRequired || _answers.containsKey(question.id);
  }

  // Cevabı kaydeder.
  void selectAnswer(String answer) {
    final question = currentQuestion;

    if (question == null) {
      return;
    }

    if (!question.options.contains(answer)) {
      throw ArgumentError('Geçersiz cevap seçildi.');
    }

    _answers[question.id] = answer;

    notifyListeners();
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

  // Vakayı baştan başlatır.
  void resetCase() {
    _currentIndex = 0;

    _answers.clear();

    notifyListeners();
  }
}
