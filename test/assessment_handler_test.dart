import 'package:flutter_test/flutter_test.dart';

import 'package:medi_assist/domain/strategies/headache_strategy.dart';
import 'package:medi_assist/domain/usecases/evaluate_case_usecase.dart';

void main() {
  const useCase = EvaluateCaseUseCase();

  group('Assessment Handler Tests', () {
    test('Eksik cevaplar tespit edilmeli', () {
      final result = useCase.call(
        questions: HeadacheStrategy().generateQuestions(),
        answers: {},
      );

      expect(result.missingCount, 4);
      expect(result.hasNotices, isTrue);
    });

    test('Belirsiz cevap tespit edilmeli', () {
      final result = useCase.call(
        questions: HeadacheStrategy().generateQuestions(),
        answers: {'headache_2': 'Bilinmiyor'},
      );

      expect(result.uncertainCount, 1);
    });

    test('İnceleme kuralı tetiklenmeli', () {
      final result = useCase.call(
        questions: HeadacheStrategy().generateQuestions(),
        answers: {'headache_2': 'Evet'},
      );

      expect(result.reviewCount, 1);
    });

    test('Bütün Handler sınıfları çalışabilmeli', () {
      final result = useCase.call(
        questions: HeadacheStrategy().generateQuestions(),
        answers: {'headache_2': 'Evet', 'headache_4': 'Bilinmiyor'},
      );

      expect(result.missingCount, 2);
      expect(result.uncertainCount, 1);
      expect(result.reviewCount, 1);
      expect(result.noticeCount, 4);
    });

    test('Kurallar tetiklenmezse bildirim olmamalı', () {
      final result = useCase.call(
        questions: HeadacheStrategy().generateQuestions(),
        answers: {
          'headache_1': 'Bugün',
          'headache_2': 'Hayır',
          'headache_3': 'Tek taraflı',
          'headache_4': 'Hayır',
        },
      );

      expect(result.notices, isEmpty);
      expect(result.hasNotices, isFalse);
    });
  });
}
