import 'package:flutter_test/flutter_test.dart';

import 'package:medi_assist/domain/entities/complaint_type.dart';
import 'package:medi_assist/domain/factories/question_strategy_factory.dart';
import 'package:medi_assist/domain/rules/conditional_question_engine.dart';
import 'package:medi_assist/domain/strategies/headache_strategy.dart';
import 'package:medi_assist/presentation/viewmodels/case_view_model.dart';

void main() {
  const engine = ConditionalQuestionEngine();

  group('Dynamic Question Tests', () {
    const triggers = {
      ComplaintType.headache: 'headache_2',
      ComplaintType.abdominalPain: 'abdominal_3',
      ComplaintType.cough: 'cough_3',
      ComplaintType.soreThroat: 'throat_2',
      ComplaintType.fever: 'fever_2',
    };

    // Beş şikâyet için ayrı ayrı test oluştur.
    for (final entry in triggers.entries) {
      test('${entry.key.name} ek soru üretmeli', () {
        final strategy = QuestionStrategyFactory.createStrategy(entry.key);

        final baseQuestions = strategy.generateQuestions();

        final trigger = baseQuestions.firstWhere((q) => q.id == entry.value);

        expect(trigger.options, contains('Evet'));

        final result = engine.buildQuestions(
          baseQuestions: baseQuestions,
          answers: {entry.value: 'Evet'},
        );

        expect(result.length, baseQuestions.length + 1);

        expect(result.map((q) => q.id).toSet().length, result.length);
      });
    }

    test('Hayır cevabında ek soru oluşturulmamalı', () {
      final result = engine.buildQuestions(
        baseQuestions: HeadacheStrategy().generateQuestions(),
        answers: {'headache_2': 'Hayır'},
      );

      expect(result.length, 4);
    });

    test('Cevap değişince ek soru ve cevabı silinmeli', () {
      final vm = CaseViewModel(strategy: HeadacheStrategy());

      addTearDown(vm.dispose);

      vm.selectAnswer(vm.currentQuestion!.options.first);
      vm.nextQuestion();

      vm.selectAnswer('Evet');
      vm.nextQuestion();

      expect(vm.currentQuestion!.id, 'headache_followup_1');

      vm.selectAnswer('Dakikalar içinde');

      vm.previousQuestion();

      vm.selectAnswer('Hayır');

      expect(vm.totalQuestions, 4);

      expect(vm.answers.containsKey('headache_followup_1'), isFalse);
    });

    test('Vaka sıfırlanınca ek sorular kaldırılmalı', () {
      final vm = CaseViewModel(strategy: HeadacheStrategy());

      addTearDown(vm.dispose);

      vm.selectAnswer(vm.currentQuestion!.options.first);
      vm.nextQuestion();

      vm.selectAnswer('Evet');

      expect(vm.totalQuestions, 5);

      vm.resetCase();

      expect(vm.totalQuestions, 4);
      expect(vm.answers, isEmpty);
      expect(vm.currentIndex, 0);
    });
  });
}
