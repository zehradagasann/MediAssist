import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../domain/entities/diagnosis_result.dart';
import '../views/disease_library_view.dart';

class DiagnosisPanel extends StatelessWidget {
  final DiagnosisResult result;
  final String source;

  const DiagnosisPanel({
    super.key,
    required this.result,
    this.source = 'NICE CG150 - Headaches in over 12s',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Ayırıcı Tanı Adayları',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),

        const SizedBox(height: 12),

        if (!result.hasCandidates) _buildMessageCard(),

        ...result.candidates.map((candidate) => _buildDiagnosisCard(candidate)),

        const SizedBox(height: 12),

        if (result.status != DiagnosisStatus.notSupported)
          Card(
            child: ListTile(
              leading: const Icon(
                Icons.menu_book_outlined,
                color: AppColors.primary,
              ),

              title: const Text('Klinik bilgi kaynağı'),

              subtitle: Text(source),
            ),
          ),

        if (result.hasCandidates)
          Padding(
            padding: const EdgeInsets.only(top: 12),

            child: Text(
              result.message,
              style: const TextStyle(color: AppColors.textSecondary),
            ),
          ),

        const SizedBox(height: 12),

        const Text(
          'Bu sonuçlar doğrulanmamış eğitim örüntülerine '
          'dayanır. Gerçek hastalarda tanı, triyaj veya '
          'tedavi amacıyla kullanılmamalıdır.',
          style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
      ],
    );
  }

  Widget _buildMessageCard() {
    final requiresReview = result.status == DiagnosisStatus.reviewRequired;

    return Card(
      color: AppColors.surface,

      child: ListTile(
        contentPadding: const EdgeInsets.all(16),

        leading: Icon(
          requiresReview ? Icons.warning_amber_rounded : Icons.info_outline,

          color: requiresReview ? AppColors.warning : AppColors.primary,
        ),

        title: Text(
          requiresReview ? 'Öncelikli değerlendirme' : 'Tanı eşleştirme sonucu',

          style: const TextStyle(fontWeight: FontWeight.bold),
        ),

        subtitle: Text(result.message),
      ),
    );
  }

  Widget _buildDiagnosisCard(DiagnosisCandidate candidate) {
    return Container(
      width: double.infinity,

      margin: const EdgeInsets.only(bottom: 16),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: AppColors.surface,

        borderRadius: BorderRadius.circular(16),

        border: Border.all(color: AppColors.primary),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              const Icon(
                Icons.psychology_outlined,
                color: AppColors.primary,
                size: 30,
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Text(
                  candidate.name,

                  style: const TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          const Text(
            'Eşleşen özellikler',

            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: 10),

          ...candidate.reasons.map(
            (reason) => Padding(
              padding: const EdgeInsets.only(bottom: 8),

              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const Icon(
                    Icons.check_circle_outline,
                    color: AppColors.primary,
                    size: 20,
                  ),

                  const SizedBox(width: 8),

                  Expanded(child: Text(reason)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          Builder(
            builder: (context) {
              return OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (context) {
                        return DiseaseLibraryView(initialQuery: candidate.name);
                      },
                    ),
                  );
                },

                icon: const Icon(Icons.menu_book_outlined),

                label: const Text('Hastalık Bilgisini İncele'),
              );
            },
          ),

          const Divider(),

          const Text(
            'Eğitim amaçlı tanı adayı',

            style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
