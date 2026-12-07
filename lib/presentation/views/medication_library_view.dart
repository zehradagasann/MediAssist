import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme/app_colors.dart';
import '../../domain/entities/medication.dart';
import '../../data/repositories/json_medication_repository.dart';
import 'prescription_checklist_view.dart';

class MedicationLibraryView extends StatefulWidget {
  const MedicationLibraryView({super.key});

  @override
  State<MedicationLibraryView> createState() => _MedicationLibraryViewState();
}

class _MedicationLibraryViewState extends State<MedicationLibraryView> {
  late final JsonMedicationRepository _repository;
  late Future<List<Medication>> _medicationsFuture;

  String _query = '';
  String _category = 'Tümü';

  @override
  void initState() {
    super.initState();

    _repository = JsonMedicationRepository(loadString: rootBundle.loadString);

    _medicationsFuture = _repository.getAllMedications();
  }

  String _normalize(String value) {
    return value.toLowerCase().replaceAll('\u0307', '').replaceAll('ı', 'i');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('İlaç Rehberi')),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const Text(
                'İlaç Bilgi Bankası',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Etkin madde ve genel güvenlik bilgileri',
                style: TextStyle(color: AppColors.textSecondary),
              ),

              const SizedBox(height: 20),

              TextField(
                decoration: InputDecoration(
                  hintText: 'İlaç adı ara...',
                  prefixIcon: const Icon(Icons.search),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),

                  filled: true,
                  fillColor: AppColors.surface,
                ),

                onChanged: (value) {
                  setState(() {
                    _query = value;
                  });
                },
              ),

              const SizedBox(height: 16),

              Expanded(
                child: FutureBuilder<List<Medication>>(
                  future: _medicationsFuture,

                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (snapshot.hasError) {
                      return Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,

                          children: [
                            const Text('İlaç bilgileri yüklenemedi.'),

                            OutlinedButton(
                              onPressed: () {
                                setState(() {
                                  _medicationsFuture = _repository
                                      .getAllMedications();
                                });
                              },

                              child: const Text('Tekrar Dene'),
                            ),
                          ],
                        ),
                      );
                    }

                    final medications = snapshot.data ?? [];

                    final categories = [
                      'Tümü',
                      ...medications.map((m) => m.category).toSet(),
                    ];

                    final filtered = medications.where((medication) {
                      final matchesQuery = _normalize(medication.name)
                          .contains(_normalize(_query.trim()));

                      final matchesCategory =
                          _category == 'Tümü' ||
                          medication.category == _category;

                      return matchesQuery && matchesCategory;
                    }).toList();

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,

                          child: Row(
                            children: categories.map((category) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 8),

                                child: ChoiceChip(
                                  label: Text(category),

                                  selected: category == _category,

                                  onSelected: (_) {
                                    setState(() {
                                      _category = category;
                                    });
                                  },
                                ),
                              );
                            }).toList(),
                          ),
                        ),

                        const SizedBox(height: 12),

                        Text('${filtered.length} ilaç bulundu'),

                        const SizedBox(height: 12),

                        Expanded(
                          child: filtered.isEmpty
                              ? const Center(child: Text('İlaç bulunamadı.'))
                              : ListView.builder(
                                  itemCount: filtered.length,

                                  itemBuilder: (context, index) {
                                    final medication = filtered[index];

                                    return Card(
                                      child: ListTile(
                                        contentPadding: const EdgeInsets.all(
                                          14,
                                        ),

                                        leading: const CircleAvatar(
                                          backgroundColor:
                                              AppColors.lightPrimary,

                                          child: Icon(
                                            Icons.medication_outlined,
                                            color: AppColors.primary,
                                          ),
                                        ),

                                        title: Text(
                                          medication.name,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),

                                        subtitle: Text(medication.category),

                                        trailing: const Icon(
                                          Icons.chevron_right,
                                        ),

                                        onTap: () {
                                          Navigator.of(context).push(
                                            MaterialPageRoute<void>(
                                              builder: (_) =>
                                                  MedicationDetailView(
                                                    medication: medication,
                                                  ),
                                            ),
                                          );
                                        },
                                      ),
                                    );
                                  },
                                ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              const Text(
                'Eğitim amaçlıdır. Kişiye özel ilaç '
                'veya doz önerisi içermez.',
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MedicationDetailView extends StatelessWidget {
  final Medication medication;

  const MedicationDetailView({super.key, required this.medication});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('İlaç Bilgisi')),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),

          children: [
            const Icon(
              Icons.medication_outlined,
              size: 76,
              color: AppColors.primary,
            ),

            const SizedBox(height: 16),

            Text(
              medication.name,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),

            Text(
              medication.category,
              style: const TextStyle(color: AppColors.textSecondary),
            ),

            const SizedBox(height: 24),

            _sectionTitle('Genel Bilgi'),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(medication.description),
              ),
            ),

            const SizedBox(height: 20),

            _sectionTitle('Güvenlik Bilgileri'),

            ...medication.warnings.map(
              (warning) => Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.warning_amber_rounded,
                    color: AppColors.warning,
                  ),

                  title: Text(warning),
                ),
              ),
            ),

            const SizedBox(height: 20),

            FilledButton.icon(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const PrescriptionChecklistView(),
                  ),
                );
              },

              icon: const Icon(Icons.fact_check_outlined),

              label: const Text('Reçete Öncesi Kontroller'),
            ),

            const SizedBox(height: 24),

            _sectionTitle('Bilgi Kaynağı'),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      medication.source,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),

                    const SizedBox(height: 10),

                    SelectableText(
                      medication.sourceUrl,
                      style: const TextStyle(color: AppColors.primary),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Bu bilgiler kapsamlı ürün bilgisi yerine '
              'geçmez. Gerçek hastalarda güncel resmi '
              'ürün bilgileri ve klinik değerlendirme '
              'esas alınmalıdır.',
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 21,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      ),
    );
  }
}
