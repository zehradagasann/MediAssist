import 'package:flutter/material.dart';

import '../widgets/training_history_save_button.dart';

import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../domain/entities/complaint.dart';
import '../viewmodels/case_view_model.dart';
import '../widgets/assessment_panel.dart';
import '../../domain/engines/diagnosis_engine.dart';
import '../widgets/diagnosis_panel.dart';
import '../../domain/rules/additional_diagnosis_catalog.dart';

class QuestionView extends StatelessWidget {
  final Complaint complaint;

  const QuestionView({super.key, required this.complaint});

  @override
  Widget build(BuildContext context) {
    // ViewModel'i dinliyoruz.
    final viewModel = context.watch<CaseViewModel>();

    // Vaka tamamlandıysa özet ekranını göster.
    if (viewModel.isCompleted) {
      return _buildCompletedView(context, viewModel);
    }

    final question = viewModel.currentQuestion;

    // Null kontrolü
    if (question == null) {
      return const Scaffold(body: Center(child: Text('Soru bulunamadı.')));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Anamnez Asistanı')),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),

          children: [
            Text(
              complaint.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Kurgusal eğitim vakası',
              style: TextStyle(color: AppColors.textSecondary),
            ),

            const SizedBox(height: 20),

            Text(
              'Soru ${viewModel.currentIndex + 1}'
              ' / ${viewModel.totalQuestions}',
            ),

            const SizedBox(height: 10),

            LinearProgressIndicator(
              value: viewModel.progress,
              minHeight: 8,
              borderRadius: BorderRadius.circular(10),
              backgroundColor: AppColors.lightPrimary,
              color: AppColors.primary,
            ),

            const SizedBox(height: 28),

            Text(
              question.text,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),

            const SizedBox(height: 20),

            // Soru seçeneklerini oluştur.
            ...question.options.map((option) {
              final isSelected = viewModel.selectedAnswer == option;

              return Card(
                color: isSelected ? AppColors.lightPrimary : AppColors.surface,

                margin: const EdgeInsets.only(bottom: 12),

                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),

                  leading: Icon(
                    isSelected
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                    color: AppColors.primary,
                  ),

                  title: Text(option),

                  selected: isSelected,

                  onTap: () {
                    context.read<CaseViewModel>().selectAnswer(option);
                  },
                ),
              );
            }),

            const SizedBox(height: 24),

            // Sonraki soru butonu
            FilledButton(
              onPressed: viewModel.canGoNext
                  ? () {
                      context.read<CaseViewModel>().nextQuestion();
                    }
                  : null,

              child: Text(
                viewModel.currentIndex == viewModel.totalQuestions - 1
                    ? 'Vakayı Tamamla'
                    : 'Sonraki Soru',
              ),
            ),

            const SizedBox(height: 12),

            // Önceki soru butonu
            OutlinedButton(
              onPressed: viewModel.currentIndex > 0
                  ? () {
                      context.read<CaseViewModel>().previousQuestion();
                    }
                  : null,

              child: const Text('Önceki Soru'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompletedView(BuildContext context, CaseViewModel viewModel) {
    final diagnosisResult = const DiagnosisEngine().evaluate(
      complaintType: complaint.type,
      answers: viewModel.answers,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Vaka Özeti')),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),

          children: [
            const Icon(
              Icons.check_circle_outline,
              color: AppColors.primary,
              size: 80,
            ),

            const SizedBox(height: 16),

            const Text(
              'Vaka Tamamlandı!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            Text(
              '${viewModel.answers.length} soru cevaplandı.',
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 24),
            TrainingHistorySaveButton(
              title: complaint.name,
              result: diagnosisResult,
              questionCount: viewModel.answers.length,
            ),
            const SizedBox(height: 16),
            DiagnosisPanel(
              result: diagnosisResult,
              source:
                  AdditionalDiagnosisCatalog.forType(complaint.type)?.source ??
                  'NICE CG150 - Headaches in over 12s',
            ),

            const SizedBox(height: 24),

            AssessmentPanel(result: viewModel.assessment),

            const SizedBox(height: 24),

            const Text(
              'Verilen Cevaplar',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            ...viewModel.questions.map(
              (question) => Card(
                child: ListTile(
                  title: Text(question.text),

                  subtitle: Text(
                    viewModel.answers[question.id] ?? 'Cevaplanmadı',
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Bu özet yalnızca eğitim amaçlıdır. '
              'Tıbbi teşhis veya tedavi önerisi içermez.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),

            const SizedBox(height: 20),

            FilledButton(
              onPressed: () {
                context.read<CaseViewModel>().resetCase();
              },
              child: const Text('Vakayı Yeniden Başlat'),
            ),

            const SizedBox(height: 12),

            OutlinedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Şikâyet Seçimine Dön'),
            ),
          ],
        ),
      ),
    );
  }
}
