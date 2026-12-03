import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  // Şikâyet kategorilerini gösteren alt panel.
  void _showComplaints(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: ListView(
            shrinkWrap: true,
            children: [
              const ListTile(
                title: Text(
                  'Desteklenen şikâyetler',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),

              ...AppConstants.complaints.map(
                (complaint) => ListTile(
                  leading: const Icon(Icons.medical_services_outlined),
                  title: Text(complaint),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          AppConstants.appName,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListView(
              padding: const EdgeInsets.all(20),

              children: [
                // Karşılama kartı
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Icon(
                        Icons.medical_services_outlined,
                        color: Colors.white,
                        size: 42,
                      ),

                      SizedBox(height: 16),

                      Text(
                        'Hoş geldiniz, Doktor!',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      SizedBox(height: 8),

                      Text(
                        AppConstants.appSubtitle,
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                FilledButton.icon(
                  onPressed: () => _showComplaints(context),
                  icon: const Icon(Icons.add_circle_outline),
                  label: const Text('Şikâyet kategorilerini gör'),
                ),

                const SizedBox(height: 28),

                const Text(
                  'MediAssist Modülleri',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),

                const SizedBox(height: 12),

                const Card(
                  child: ListTile(
                    leading: Icon(Icons.assignment_outlined),
                    title: Text('Anamnez Asistanı'),
                    subtitle: Text('Dinamik soru sistemi'),
                  ),
                ),

                const Card(
                  child: ListTile(
                    leading: Icon(Icons.health_and_safety),
                    title: Text('Risk Değerlendirmesi'),
                    subtitle: Text('Eğitim amaçlı kontroller'),
                  ),
                ),

                const Card(
                  child: ListTile(
                    leading: Icon(Icons.medication_outlined),
                    title: Text('İlaç Rehberi'),
                    subtitle: Text('İlaç bilgi kaynakları'),
                  ),
                ),

                const Card(
                  child: ListTile(
                    leading: Icon(Icons.school_outlined),
                    title: Text('Vaka Simülasyonu'),
                    subtitle: Text('Kurgusal hasta senaryoları'),
                  ),
                ),

                const SizedBox(height: 20),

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
}
