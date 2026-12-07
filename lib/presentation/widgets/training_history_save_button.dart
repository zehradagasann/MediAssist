import 'package:flutter/material.dart';

import '../../data/repositories/local_training_history_repository.dart';
import '../../domain/entities/diagnosis_result.dart';
import '../../domain/entities/training_history_entry.dart';

class TrainingHistorySaveButton extends StatefulWidget {
  final String title;
  final DiagnosisResult result;
  final int? questionCount;
  final String? selection;

  const TrainingHistorySaveButton({
    super.key,
    required this.title,
    required this.result,
    this.questionCount,
    this.selection,
  });

  @override
  State<TrainingHistorySaveButton> createState() =>
      _TrainingHistorySaveButtonState();
}

class _TrainingHistorySaveButtonState extends State<TrainingHistorySaveButton> {
  bool _busy = false;
  bool _saved = false;
  late final DateTime _createdAt = DateTime.now();

  Future<void> _save() async {
    setState(() => _busy = true);
    try {
      await LocalTrainingHistoryRepository.device.save(
        TrainingHistoryEntry(
          id: _createdAt.microsecondsSinceEpoch.toString(),
          createdAt: _createdAt,
          title: widget.title,
          status: widget.result.status.name,
          candidates: widget.result.candidates.map((c) => c.name).toList(),
          questionCount: widget.questionCount,
          selection: widget.selection,
        ),
      );
      if (!mounted) return;
      setState(() => _saved = true);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Eğitim özeti yerel geçmişe eklendi.')),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Kayıt başarısız. Tekrar deneyin.')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: _busy || _saved ? null : _save,
      icon: Icon(_saved ? Icons.check : Icons.save_outlined),
      label: Text(
        _saved
            ? 'Geçmişe kaydedildi'
            : _busy
            ? 'Kaydediliyor...'
            : 'Eğitim Özetini Kaydet',
      ),
    );
  }
}
