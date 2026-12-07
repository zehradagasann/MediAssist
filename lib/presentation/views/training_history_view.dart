import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../data/repositories/local_training_history_repository.dart';
import '../../domain/entities/training_history_entry.dart';
import '../../domain/repositories/training_history_repository.dart';

class TrainingHistoryView extends StatefulWidget {
  const TrainingHistoryView({super.key});

  @override
  State<TrainingHistoryView> createState() => _TrainingHistoryViewState();
}

class _TrainingHistoryViewState extends State<TrainingHistoryView> {
  final TrainingHistoryRepository _repository =
      LocalTrainingHistoryRepository.device;
  late Future<List<TrainingHistoryEntry>> _future = _repository.getAll();
  bool _busy = false;

  void _reload() {
    setState(() {
      _future = _repository.getAll();
    });
  }

  Future<void> _delete({String? id}) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          id == null ? 'Tüm geçmiş silinsin mi?' : 'Kayıt silinsin mi?',
        ),
        content: const Text('Bu işlem geri alınamaz.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Sil'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _busy = true);
    try {
      if (id == null) {
        await _repository.clear();
      } else {
        await _repository.remove(id);
      }
      if (mounted) _reload();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Silme işlemi başarısız.')));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String _status(String status) => switch (status) {
    'matched' => 'Eğitim örüntüsü eşleşti',
    'noMatch' => 'Eşleşme yok',
    'reviewRequired' => 'Öncelikli değerlendirme',
    'insufficientInformation' => 'Yetersiz bilgi',
    _ => 'Değerlendirme yok',
  };

  String _date(DateTime date) {
    final local = date.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(local.day)}.${two(local.month)}.${local.year} '
        '${two(local.hour)}:${two(local.minute)}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vaka Geçmişi'),
        actions: [
          IconButton(
            tooltip: 'Yenile',
            onPressed: _busy ? null : _reload,
            icon: const Icon(Icons.refresh),
          ),
          IconButton(
            tooltip: 'Tüm geçmişi sil',
            onPressed: _busy ? null : () => _delete(),
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: SafeArea(
        child: FutureBuilder<List<TrainingHistoryEntry>>(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Geçmiş yüklenemedi.'),
                    TextButton(
                      onPressed: _reload,
                      child: const Text('Tekrar dene'),
                    ),
                  ],
                ),
              );
            }
            final entries = snapshot.data ?? [];
            if (entries.isEmpty) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.history, size: 64, color: AppColors.primary),
                      SizedBox(height: 16),
                      Text(
                        'Henüz kayıtlı eğitim vakası yok.',
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Bir vaka tamamlandığında Eğitim Özetini Kaydet butonunu kullan.',
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              );
            }
            return ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text(
                  '${entries.length} kayıtlı eğitim özeti',
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Son 100 kayıt cihazda tutulur. Ham cevaplar ve hasta kimliği saklanmaz.',
                ),
                const SizedBox(height: 16),
                ...entries.map(
                  (entry) => Card(
                    child: ListTile(
                      leading: const Icon(
                        Icons.history_edu,
                        color: AppColors.primary,
                      ),
                      title: Text(entry.title),
                      subtitle: Text(
                        [
                          _date(entry.createdAt),
                          _status(entry.status),
                          if (entry.questionCount != null)
                            '${entry.questionCount} cevap',
                          if (entry.selection != null)
                            'Simülasyon seçimi: ${entry.selection}',
                          if (entry.candidates.isNotEmpty)
                            'Örüntüler: ${entry.candidates.join(', ')}',
                        ].join('\n'),
                      ),
                      trailing: IconButton(
                        tooltip: 'Kaydı sil',
                        onPressed: _busy ? null : () => _delete(id: entry.id),
                        icon: const Icon(Icons.delete_outline),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
