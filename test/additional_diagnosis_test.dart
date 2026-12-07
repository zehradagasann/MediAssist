import 'package:flutter_test/flutter_test.dart';

import 'package:medi_assist/domain/entities/complaint_type.dart';
import 'package:medi_assist/domain/entities/diagnosis_result.dart';
import 'package:medi_assist/domain/engines/diagnosis_engine.dart';
import 'package:medi_assist/domain/rules/additional_diagnosis_catalog.dart';
import 'package:medi_assist/domain/factories/question_strategy_factory.dart';
import 'package:medi_assist/domain/strategies/additional_education_strategy.dart';

void main() {
  const engine = DiagnosisEngine();

  final types = [
    ComplaintType.abdominalPain,
    ComplaintType.cough,
    ComplaintType.soreThroat,
    ComplaintType.fever,
  ];

  Map<String, String> createAnswers(EducationProfile profile) {
    return {
      for (final question in profile.questions) question.id: 'Hayır',
      'cough_3': 'Hayır',
    };
  }

  group('Additional Diagnosis Tests', () {
    for (final type in types) {
      final profile = AdditionalDiagnosisCatalog.forType(type)!;

      for (final rule in profile.rules) {
        test('${type.name}: ${rule.name} eşleşmeli', () {
          final answers = createAnswers(profile);

          answers.addAll(rule.expectedAnswers);

          final result = engine.evaluate(complaintType: type, answers: answers);

          expect(result.status, DiagnosisStatus.matched);

          expect(result.candidates.map((c) => c.name), contains(rule.name));

          expect(result.candidates.first.reasons, isNotEmpty);
        });
      }

      test('${type.name}: uyarıda eşleştirme durmalı', () {
        final answers = createAnswers(profile);

        answers[profile.alertId] = 'Evet';

        final result = engine.evaluate(complaintType: type, answers: answers);

        expect(result.status, DiagnosisStatus.reviewRequired);

        expect(result.candidates, isEmpty);
      });
    }

    test('Eksik bilgiyle tanı üretilmemeli', () {
      final result = engine.evaluate(
        complaintType: ComplaintType.fever,
        answers: {},
      );

      expect(result.status, DiagnosisStatus.insufficientInformation);

      expect(result.candidates, isEmpty);
    });

    test('Eşleşme yoksa rastgele tanı verilmemeli', () {
      final profile = AdditionalDiagnosisCatalog.forType(ComplaintType.cough)!;

      final result = engine.evaluate(
        complaintType: ComplaintType.cough,
        answers: createAnswers(profile),
      );

      expect(result.status, DiagnosisStatus.noMatch);
      expect(result.candidates, isEmpty);
    });

    test('Birden fazla aday oluşturulabilmeli', () {
      final profile = AdditionalDiagnosisCatalog.forType(ComplaintType.fever)!;

      final answers = createAnswers(profile);

      for (final rule in profile.rules) {
        answers.addAll(rule.expectedAnswers);
      }

      final result = engine.evaluate(
        complaintType: ComplaintType.fever,
        answers: answers,
      );

      expect(result.candidates.length, 2);

      expect(
        result.candidates.map((c) => c.name),
        containsAll(['İnfluenza', 'Akut gastroenterit']),
      );
    });

    test('Yeni Strategy sınıfları soru üretebilmeli', () {
      for (final type in types) {
        final profile = AdditionalDiagnosisCatalog.forType(type)!;

        final baseStrategy = QuestionStrategyFactory.createStrategy(type);

        final strategy = AdditionalEducationStrategy(baseStrategy, profile);

        final questions = strategy.generateQuestions();

        expect(
          questions.length,
          baseStrategy.generateQuestions().length + profile.questions.length,
        );

        expect(questions.map((q) => q.id).toSet().length, questions.length);

        expect(questions.first.id, profile.alertId);
      }
    });
  });
}
