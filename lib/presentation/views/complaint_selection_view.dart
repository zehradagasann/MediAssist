import 'package:flutter/material.dart';

import '../../domain/strategies/headache_education_strategy.dart';

import 'package:provider/provider.dart';

import '../../core/constants/complaint_catalog.dart';
import '../../core/theme/app_colors.dart';

import '../../domain/entities/complaint.dart';
import '../../domain/entities/complaint_type.dart';
import '../../domain/factories/question_strategy_factory.dart';

import '../viewmodels/case_view_model.dart';
import 'question_view.dart';
import '../../domain/rules/additional_diagnosis_catalog.dart';
import '../../domain/strategies/additional_education_strategy.dart';
import '../../domain/strategies/question_strategy.dart';

class ComplaintSelectionView extends StatelessWidget {
  const ComplaintSelectionView({super.key});

  // Şikâyet türüne uygun ikon döndürür.
  IconData _getIcon(ComplaintType type) {
    switch (type) {
      case ComplaintType.headache:
        return Icons.psychology_outlined;

      case ComplaintType.abdominalPain:
        return Icons.monitor_heart_outlined;

      case ComplaintType.cough:
        return Icons.air;

      case ComplaintType.soreThroat:
        return Icons.record_voice_over_outlined;

      case ComplaintType.fever:
        return Icons.thermostat;
    }
  }

  void _startCase(BuildContext context, Complaint complaint) {
    final baseStrategy = QuestionStrategyFactory.createStrategy(complaint.type);

    final profile = AdditionalDiagnosisCatalog.forType(complaint.type);

    final QuestionStrategy strategy;

    if (complaint.type == ComplaintType.headache) {
      strategy = HeadacheEducationStrategy(baseStrategy);
    } else if (profile != null) {
      strategy = AdditionalEducationStrategy(baseStrategy, profile);
    } else {
      strategy = baseStrategy;
    }

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) {
          return ChangeNotifierProvider(
            create: (_) => CaseViewModel(strategy: strategy),
            child: QuestionView(complaint: complaint),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Yeni Vaka')),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),

          children: [
            const Text(
              'Şikâyet seçiniz',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Kurgusal eğitim vakasının temel şikâyetini seçiniz.',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 15),
            ),

            const SizedBox(height: 24),

            ...ComplaintCatalog.complaints.map(
              (complaint) => Card(
                margin: const EdgeInsets.only(bottom: 12),

                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),

                  leading: CircleAvatar(
                    backgroundColor: AppColors.lightPrimary,
                    child: Icon(
                      _getIcon(complaint.type),
                      color: AppColors.primary,
                    ),
                  ),

                  title: Text(
                    complaint.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  subtitle: Text(complaint.description),

                  trailing: const Icon(
                    Icons.chevron_right,
                    color: AppColors.primary,
                  ),

                  onTap: () => _startCase(context, complaint),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
