import 'package:flutter_test/flutter_test.dart';

import 'package:medi_assist/domain/entities/complaint_type.dart';
import 'package:medi_assist/domain/factories/question_strategy_factory.dart';
import 'package:medi_assist/domain/strategies/headache_strategy.dart';
import 'package:medi_assist/domain/strategies/cough_strategy.dart';

void main() {
  group('Question Strategy Tests', () {
    // Test 1: Baş ağrısı stratejisi doğru oluşturuluyor mu?
    test('Baş ağrısı için doğru strateji oluşturulmalı', () {
      final strategy = QuestionStrategyFactory.createStrategy(
        ComplaintType.headache,
      );

      expect(strategy, isA<HeadacheStrategy>());
    });

    // Test 2: Öksürük stratejisi doğru oluşturuluyor mu?
    test('Öksürük için doğru strateji oluşturulmalı', () {
      final strategy = QuestionStrategyFactory.createStrategy(
        ComplaintType.cough,
      );

      expect(strategy, isA<CoughStrategy>());
    });

    // Test 3: Bütün şikâyetler soru üretebiliyor mu?
    test('Her şikâyet soru üretebilmeli', () {
      for (final type in ComplaintType.values) {
        final strategy = QuestionStrategyFactory.createStrategy(type);

        final questions = strategy.generateQuestions();

        expect(questions, isNotEmpty);
      }
    });

    // Test 4: Soru kimlikleri benzersiz mi?
    test('Soru kimlikleri benzersiz olmalı', () {
      for (final type in ComplaintType.values) {
        final strategy = QuestionStrategyFactory.createStrategy(type);

        final questions = strategy.generateQuestions();

        final ids = questions.map((q) => q.id).toSet();

        expect(ids.length, questions.length);
      }
    });
  });
}
