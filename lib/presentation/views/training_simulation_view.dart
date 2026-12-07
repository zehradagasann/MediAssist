import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../domain/engines/diagnosis_engine.dart';
import '../../domain/entities/diagnosis_result.dart';
import '../../domain/rules/training_case_catalog.dart';
import '../widgets/training_history_save_button.dart';

class TrainingSimulationView extends StatelessWidget {
  const TrainingSimulationView({super.key});

  @override
  Widget build(BuildContext context) {
    final cases = TrainingCaseCatalog.cases;
    return Scaffold(
      appBar: AppBar(title: const Text('Vaka Simülasyonları')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Eğitim senaryoları',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Kurgusal vakaları incele ve yazılımın hangi eğitim kuralını tetikleyeceğini tahmin et.',
            ),
            const SizedBox(height: 16),
            ...cases.map(
              (trainingCase) => Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: const Icon(
                    Icons.school_outlined,
                    color: AppColors.primary,
                  ),
                  title: Text(trainingCase.title),
                  subtitle: const Text('Örnek kural eşleştirme alıştırması'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) =>
                          _TrainingCaseView(trainingCase: trainingCase),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Bu alıştırmalar klinik yeterlilik ölçmez ve gerçek hasta değerlendirmesi için kullanılamaz.',
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}

class _TrainingCaseView extends StatefulWidget {
  final TrainingCase trainingCase;
  const _TrainingCaseView({required this.trainingCase});

  @override
  State<_TrainingCaseView> createState() => _TrainingCaseViewState();
}

class _TrainingCaseViewState extends State<_TrainingCaseView> {
  String? _selected;
  DiagnosisResult? _result;

  void _evaluate() {
    final trainingCase = widget.trainingCase;
    setState(() {
      _result = const DiagnosisEngine().evaluate(
        complaintType: trainingCase.type,
        answers: trainingCase.answers,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final trainingCase = widget.trainingCase;
    final result = _result;
    final matches = result == null
        ? false
        : result.status == DiagnosisStatus.reviewRequired
        ? _selected == TrainingCaseCatalog.reviewChoice
        : result.candidates.any((candidate) => candidate.name == _selected);
    return Scaffold(
      appBar: AppBar(title: Text(trainingCase.title)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Kurgusal vaka',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(trainingCase.description),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Motor hangi örüntüyü eşleştirir?',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...trainingCase.choices.map(
              (choice) => Card(
                child: ListTile(
                  selected: _selected == choice,
                  leading: Icon(
                    _selected == choice
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                    color: AppColors.primary,
                  ),
                  title: Text(choice),
                  onTap: result != null
                      ? null
                      : () => setState(() => _selected = choice),
                ),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _selected == null || result != null ? null : _evaluate,
              child: const Text('Cevabı Kontrol Et'),
            ),
            if (result != null) ...[
              const SizedBox(height: 20),
              Card(
                child: ListTile(
                  leading: Icon(
                    matches ? Icons.check_circle_outline : Icons.info_outline,
                    color: AppColors.primary,
                  ),
                  title: Text(
                    matches
                        ? 'Motorla aynı seçimi yaptın.'
                        : 'Seçimin motor sonucuyla eşleşmedi.',
                  ),
                  subtitle: Text(result.message),
                ),
              ),
              ...result.candidates.map(
                (candidate) => Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          candidate.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 19,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        ...candidate.reasons.map(
                          (reason) => Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Text('• $reason'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TrainingHistorySaveButton(
                title: trainingCase.title,
                result: result,
                selection: _selected,
              ),
              OutlinedButton(
                onPressed: () => setState(() {
                  _selected = null;
                  _result = null;
                }),
                child: const Text('Yeniden Dene'),
              ),
            ],
            const SizedBox(height: 16),
            const Text(
              'Sonuç yalnızca mevcut yazılım kurallarıyla karşılaştırmadır; kesin tanı veya klinik doğruluk göstergesi değildir.',
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
