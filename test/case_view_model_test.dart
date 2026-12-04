import 'package:flutter_test/flutter_test.dart';

import 'package:medi_assist/domain/strategies/headache_strategy.dart';
import 'package:medi_assist/presentation/viewmodels/case_view_model.dart';

void main() {
  late CaseViewModel viewModel;

  setUp(() {
    viewModel = CaseViewModel(strategy: HeadacheStrategy());
  });

  tearDown(() {
    viewModel.dispose();
  });

  test('Vaka ilk sorudan başlamalı', () {
    expect(viewModel.currentIndex, 0);
    expect(viewModel.totalQuestions, 4);
    expect(viewModel.isCompleted, false);
  });

  test('Cevap verilmeden sonraki soruya geçilememeli', () {
    viewModel.nextQuestion();

    expect(viewModel.currentIndex, 0);
  });

  test('Cevap doğru şekilde kaydedilmeli', () {
    viewModel.selectAnswer('Bugün');

    expect(viewModel.selectedAnswer, 'Bugün');
    expect(viewModel.canGoNext, true);
  });

  test('Sonraki soruya geçilebilmeli', () {
    viewModel.selectAnswer('Bugün');

    viewModel.nextQuestion();

    expect(viewModel.currentIndex, 1);
  });

  test('Önceki soruya dönünce cevap korunmalı', () {
    viewModel.selectAnswer('Bugün');
    viewModel.nextQuestion();
    viewModel.previousQuestion();

    expect(viewModel.selectedAnswer, 'Bugün');
  });

  test('Geçersiz cevap kabul edilmemeli', () {
    expect(() => viewModel.selectAnswer('Geçersiz'), throwsArgumentError);
  });

  test('Bütün sorular cevaplanınca vaka tamamlanmalı', () {
    while (!viewModel.isCompleted) {
      viewModel.selectAnswer(viewModel.currentQuestion!.options.first);

      viewModel.nextQuestion();
    }

    expect(viewModel.isCompleted, true);
    expect(viewModel.currentQuestion, isNull);
    expect(viewModel.progress, 1.0);
  });

  test('Vaka sıfırlanabilmeli', () {
    viewModel.selectAnswer('Bugün');
    viewModel.nextQuestion();

    viewModel.resetCase();

    expect(viewModel.currentIndex, 0);
    expect(viewModel.answers, isEmpty);
  });

  test('Cevap değiştiğinde dinleyiciler bilgilendirilmeli', () {
    int notificationCount = 0;

    viewModel.addListener(() {
      notificationCount++;
    });

    viewModel.selectAnswer('Bugün');

    expect(notificationCount, 1);
  });
}
