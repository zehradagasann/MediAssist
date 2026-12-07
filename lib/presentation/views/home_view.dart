import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';

import 'complaint_selection_view.dart';
import 'medication_library_view.dart';
import 'disease_library_view.dart';
import 'prescription_checklist_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  void _startNewCase(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const ComplaintSelectionView(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        centerTitle: true,
      ),

      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 600,
            ),

            child: ListView(
              padding: const EdgeInsets.all(20),

              children: [
                // KARŞILAMA KARTI

                Container(
                  padding: const EdgeInsets.all(24),

                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: const Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [
                      Icon(
                        Icons.medical_services_outlined,
                        color: Colors.white,
                        size: 42,
                      ),

                      SizedBox(height: 20),

                      Text(
                        'Hoş geldiniz, Doktor!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 8),

                      Text(
                        AppConstants.appSubtitle,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // YENİ VAKA BAŞLATMA

                FilledButton.icon(
                  onPressed: () => _startNewCase(context),

                  icon: const Icon(
                    Icons.add_circle_outline,
                  ),

                  label: const Text(
                    'Yeni Eğitim Vakası Başlat',
                  ),
                ),

                const SizedBox(height: 28),

                const Text(
                  'MediAssist Modülleri',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),

                const SizedBox(height: 16),

                // ANAMNEZ ASİSTANI

                _buildModuleCard(
                  icon: Icons.assignment_outlined,
                  title: 'Anamnez Asistanı',
                  subtitle: 'Dinamik soru sistemi',
                  onTap: () => _startNewCase(context),
                ),

                // RİSK DEĞERLENDİRMESİ

                _buildModuleCard(
                  icon: Icons.health_and_safety_outlined,
                  title: 'Risk Değerlendirmesi',
                  subtitle: 'Eğitim amaçlı vaka kontrolleri',
                  onTap: () => _startNewCase(context),
                ),

                // İLAÇ REHBERİ

                _buildModuleCard(
                  icon: Icons.medication_outlined,
                  title: 'İlaç Rehberi',
                  subtitle: 'İlaç bilgi kaynakları',

                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            const MedicationLibraryView(),
                      ),
                    );
                  },
                ),

                // HASTALIK KÜTÜPHANESİ

                _buildModuleCard(
                  icon: Icons.menu_book_outlined,
                  title: 'Hastalık Kütüphanesi',
                  subtitle: 'Klinik bilgi bankası',

                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            const DiseaseLibraryView(),
                      ),
                    );
                  },
                ),

                // REÇETE ÖNCESİ KONTROLLER

                _buildModuleCard(
                  icon: Icons.fact_check_outlined,
                  title: 'Reçete Öncesi Kontroller',
                  subtitle: 'Güvenlik kontrol listesi',

                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            const PrescriptionChecklistView(),
                      ),
                    );
                  },
                ),

                // VAKA SİMÜLASYONU

                _buildModuleCard(
                  icon: Icons.school_outlined,
                  title: 'Vaka Simülasyonu',
                  subtitle: 'Kurgusal hasta senaryoları',

                  onTap: () {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Vaka simülasyonu modülü '
                          'geliştirme aşamasındadır.',
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 24),

                const Text(
                  AppConstants.disclaimer,

                  textAlign: TextAlign.center,

                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Bütün modüller için ortak kart tasarımı.

  Widget _buildModuleCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),

      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 10,
        ),

        leading: Icon(
          icon,
          color: AppColors.primary,
          size: 28,
        ),

        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),

        subtitle: Text(subtitle),

        trailing: const Icon(
          Icons.chevron_right,
          color: AppColors.primary,
        ),

        onTap: onTap,
      ),
    );
  }
}