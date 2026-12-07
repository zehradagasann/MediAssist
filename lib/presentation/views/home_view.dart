import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import 'complaint_selection_view.dart';
import 'disease_library_view.dart';
import 'medication_library_view.dart';
import 'prescription_checklist_view.dart';
import 'training_history_view.dart';
import 'training_simulation_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _selectedIndex = 0;

  void _select(int index) => setState(() => _selectedIndex = index);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: switch (_selectedIndex) {
        1 => const DiseaseLibraryView(),
        2 => const TrainingSimulationView(),
        3 => const TrainingHistoryView(),
        _ => _Dashboard(onSelect: _select),
      },
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _select,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Ana Sayfa',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            label: 'Kütüphane',
          ),
          NavigationDestination(
            icon: Icon(Icons.school_outlined),
            label: 'Simülasyon',
          ),
          NavigationDestination(icon: Icon(Icons.history), label: 'Geçmiş'),
        ],
      ),
    );
  }
}

class _Dashboard extends StatelessWidget {
  final ValueChanged<int> onSelect;
  const _Dashboard({required this.onSelect});

  void _open(BuildContext context, Widget view) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => view));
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
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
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
                      SizedBox(height: 12),
                      Text(
                        'V1.0 • Klinik eğitim prototipi',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: () =>
                      _open(context, const ComplaintSelectionView()),
                  icon: const Icon(Icons.add_circle_outline),
                  label: const Text('Yeni Eğitim Vakası Başlat'),
                ),
                const SizedBox(height: 24),
                const Text(
                  'MediAssist Modülleri',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                _module(
                  Icons.assignment_outlined,
                  'Anamnez Asistanı',
                  'Dinamik soru sistemi',
                  () => _open(context, const ComplaintSelectionView()),
                ),
                _module(
                  Icons.health_and_safety_outlined,
                  'Risk Değerlendirmesi',
                  'Eğitim amaçlı vaka kontrolleri',
                  () => _open(context, const ComplaintSelectionView()),
                ),
                _module(
                  Icons.menu_book_outlined,
                  'Hastalık Kütüphanesi',
                  'Klinik bilgi bankası',
                  () => onSelect(1),
                ),
                _module(
                  Icons.medication_outlined,
                  'İlaç Rehberi',
                  'Etkin madde bilgi kaynakları',
                  () => _open(context, const MedicationLibraryView()),
                ),
                _module(
                  Icons.fact_check_outlined,
                  'Reçete Öncesi Kontroller',
                  'Güvenlik kontrol listesi',
                  () => _open(context, const PrescriptionChecklistView()),
                ),
                _module(
                  Icons.school_outlined,
                  'Vaka Simülasyonu',
                  'Altı kurgusal eğitim alıştırması',
                  () => onSelect(2),
                ),
                _module(
                  Icons.history,
                  'Vaka Geçmişi',
                  'Cihazda saklanan eğitim özetleri',
                  () => onSelect(3),
                ),
                const SizedBox(height: 20),
                const Text(
                  AppConstants.disclaimer,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _module(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Icon(icon, color: AppColors.primary, size: 28),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right, color: AppColors.primary),
        onTap: onTap,
      ),
    );
  }
}
