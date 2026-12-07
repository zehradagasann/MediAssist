import 'package:flutter_test/flutter_test.dart';
import 'package:medi_assist/domain/engines/diagnosis_engine.dart';
import 'package:medi_assist/domain/entities/diagnosis_result.dart';
import 'package:medi_assist/domain/rules/training_case_catalog.dart';

void main() {
  const engine = DiagnosisEngine();
  for (final trainingCase in TrainingCaseCatalog.cases) {
    test('${trainingCase.title} mevcut eğitim motoruyla tutarlı', () {
      expect(trainingCase.choices, contains(trainingCase.expectedChoice));
      final result = engine.evaluate(
        complaintType: trainingCase.type,
        answers: trainingCase.answers,
      );
      if (trainingCase.expectedChoice == TrainingCaseCatalog.reviewChoice) {
        expect(result.status, DiagnosisStatus.reviewRequired);
        expect(result.candidates, isEmpty);
      } else {
        expect(result.status, DiagnosisStatus.matched);
        expect(
          result.candidates.map((c) => c.name),
          contains(trainingCase.expectedChoice),
        );
      }
    });
  }
}
