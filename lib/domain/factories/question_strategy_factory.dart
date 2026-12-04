import '../entities/complaint_type.dart';

import '../strategies/question_strategy.dart';
import '../strategies/headache_strategy.dart';
import '../strategies/abdominal_pain_strategy.dart';
import '../strategies/cough_strategy.dart';
import '../strategies/sore_throat_strategy.dart';
import '../strategies/fever_strategy.dart';

class QuestionStrategyFactory {
  QuestionStrategyFactory._();

  static QuestionStrategy createStrategy(ComplaintType type) {
    switch (type) {
      case ComplaintType.headache:
        return HeadacheStrategy();

      case ComplaintType.abdominalPain:
        return AbdominalPainStrategy();

      case ComplaintType.cough:
        return CoughStrategy();

      case ComplaintType.soreThroat:
        return SoreThroatStrategy();

      case ComplaintType.fever:
        return FeverStrategy();
    }
  }
}
