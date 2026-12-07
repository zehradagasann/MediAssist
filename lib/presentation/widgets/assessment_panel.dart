import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../domain/entities/assessment_result.dart';

class AssessmentPanel extends StatelessWidget {
  final AssessmentResult result;

  const AssessmentPanel({super.key, required this.result});

  IconData _getIcon(AssessmentNoticeType type) {
    switch (type) {
      case AssessmentNoticeType.missingInformation:
        return Icons.assignment_late_outlined;

      case AssessmentNoticeType.uncertainAnswer:
        return Icons.help_outline;

      case AssessmentNoticeType.reviewPrompt:
        return Icons.warning_amber_rounded;
    }
  }

  Color _getColor(AssessmentNoticeType type) {
    switch (type) {
      case AssessmentNoticeType.missingInformation:
        return AppColors.warning;

      case AssessmentNoticeType.uncertainAnswer:
        return AppColors.primary;

      case AssessmentNoticeType.reviewPrompt:
        return AppColors.warning;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        const Text(
          'Değerlendirme Sonuçları',
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),

        const SizedBox(height: 16),

        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                title: 'Eksik bilgi',
                count: result.missingCount,
                icon: Icons.assignment_outlined,
              ),
            ),

            const SizedBox(width: 8),

            Expanded(
              child: _buildStatCard(
                title: 'Belirsiz',
                count: result.uncertainCount,
                icon: Icons.help_outline,
              ),
            ),

            const SizedBox(width: 8),

            Expanded(
              child: _buildStatCard(
                title: 'İnceleme',
                count: result.reviewCount,
                icon: Icons.fact_check_outlined,
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        if (!result.hasNotices)
          const Card(
            child: ListTile(
              leading: Icon(Icons.info_outline, color: AppColors.primary),
              title: Text('Bildirim oluşturulmadı'),
              subtitle: Text(
                'Tanımlı eğitim kuralları tetiklenmedi. '
                'Bu sonuç klinik risk bulunmadığı anlamına gelmez.',
              ),
            ),
          ),

        ...result.notices.map(
          (notice) => Card(
            color: AppColors.surface,

            margin: const EdgeInsets.only(bottom: 12),

            child: ListTile(
              contentPadding: const EdgeInsets.all(14),

              leading: Icon(
                _getIcon(notice.type),
                color: _getColor(notice.type),
                size: 28,
              ),

              title: Text(
                notice.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),

              subtitle: Text(notice.message),
            ),
          ),
        ),

        const SizedBox(height: 12),

        const Text(
          'Bu değerlendirme kurgusal eğitim kurallarına '
          'dayanır. Teşhis, tedavi önerisi veya klinik '
          'risk sınıflandırması değildir.',
          style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required int count,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 6),

      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),

      child: Column(
        children: [
          Icon(icon, color: AppColors.primary),

          const SizedBox(height: 8),

          Text(
            '$count',
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
