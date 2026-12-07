import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme/app_colors.dart';
import '../../domain/entities/disease.dart';
import '../../domain/repositories/disease_repository.dart';
import '../../data/repositories/json_disease_repository.dart';

class DiseaseLibraryView extends StatefulWidget {
  final String initialQuery;

  const DiseaseLibraryView({super.key, this.initialQuery = ''});

  @override
  State<DiseaseLibraryView> createState() => _DiseaseLibraryViewState();
}

class _DiseaseLibraryViewState extends State<DiseaseLibraryView> {
  late final DiseaseRepository _repository;
  late Future<List<Disease>> _diseasesFuture;
  late final TextEditingController _searchController;

  String _query = '';
  String _category = 'Tümü';

  static const categories = [
    'Tümü',
    'Baş ağrısı',
    'Karın ağrısı',
    'Öksürük',
    'Boğaz ağrısı',
    'Ateş',
  ];

  @override
  void initState() {
    super.initState();

    _repository = JsonDiseaseRepository(loadString: rootBundle.loadString);

    _query = widget.initialQuery;

    _searchController = TextEditingController(text: _query);

    _diseasesFuture = _repository.getAllDiseases();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _normalize(String value) {
    return value.toLowerCase().replaceAll('\u0307', '').replaceAll('ı', 'i');
  }

  List<Disease> _filterDiseases(List<Disease> diseases) {
    return diseases.where((disease) {
      final matchesQuery = _normalize(disease.name)
          .contains(_normalize(_query.trim()));

      final matchesCategory =
          _category == 'Tümü' || disease.category.contains(_category);

      return matchesQuery && matchesCategory;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hastalık Kütüphanesi')),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const Text(
                'Klinik Bilgi Bankası',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Eğitim amaçlı hastalık bilgileri',
                style: TextStyle(color: AppColors.textSecondary),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: _searchController,

                decoration: InputDecoration(
                  hintText: 'Hastalık adı ara...',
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

              const SizedBox(height: 12),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,

                child: Row(
                  children: categories.map((category) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),

                      child: ChoiceChip(
                        label: Text(category),

                        selected: _category == category,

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

              const SizedBox(height: 16),

              Expanded(
                child: FutureBuilder<List<Disease>>(
                  future: _diseasesFuture,

                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (snapshot.hasError) {
                      return Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,

                          children: [
                            const Icon(
                              Icons.error_outline,
                              size: 48,
                              color: AppColors.error,
                            ),

                            const SizedBox(height: 12),

                            const Text('Hastalık bilgileri yüklenemedi.'),

                            const SizedBox(height: 12),

                            OutlinedButton(
                              onPressed: () {
                                setState(() {
                                  _diseasesFuture = _repository
                                      .getAllDiseases();
                                });
                              },

                              child: const Text('Tekrar Dene'),
                            ),
                          ],
                        ),
                      );
                    }

                    final diseases = _filterDiseases(snapshot.data ?? []);

                    if (diseases.isEmpty) {
                      return const Center(child: Text('Hastalık bulunamadı.'));
                    }

                    return ListView.builder(
                      itemCount: diseases.length,

                      itemBuilder: (context, index) {
                        final disease = diseases[index];

                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),

                          child: ListTile(
                            contentPadding: const EdgeInsets.all(14),

                            leading: const CircleAvatar(
                              backgroundColor: AppColors.lightPrimary,

                              child: Icon(
                                Icons.menu_book_outlined,
                                color: AppColors.primary,
                              ),
                            ),

                            title: Text(
                              disease.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            subtitle: Text(disease.category),

                            trailing: const Icon(Icons.chevron_right),

                            onTap: () {
                              _showDiseaseDetails(context, disease);
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ),

              const Text(
                'Bu kütüphane eğitim amaçlıdır. '
                'Tanı ve tedavi önerisi değildir.',
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDiseaseDetails(BuildContext context, Disease disease) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) {
          return DiseaseDetailView(disease: disease);
        },
      ),
    );
  }
}

class DiseaseDetailView extends StatelessWidget {
  final Disease disease;

  const DiseaseDetailView({super.key, required this.disease});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hastalık Bilgisi')),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),

          children: [
            const Icon(
              Icons.medical_information_outlined,
              size: 70,
              color: AppColors.primary,
            ),

            const SizedBox(height: 20),

            Text(
              disease.name,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              disease.category,
              style: const TextStyle(color: AppColors.textSecondary),
            ),

            const SizedBox(height: 20),

            _sectionTitle('Genel Bilgi'),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(disease.description),
              ),
            ),

            const SizedBox(height: 20),

            _sectionTitle('Yaygın Özellikler'),

            ...disease.features.map(
              (feature) => Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.check_circle_outline,
                    color: AppColors.primary,
                  ),
                  title: Text(feature),
                ),
              ),
            ),

            const SizedBox(height: 20),

            _sectionTitle('Klinik Bilgi Kaynağı'),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      disease.source,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),

                    const SizedBox(height: 12),

                    SelectableText(
                      disease.sourceUrl,
                      style: const TextStyle(color: AppColors.primary),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Belirtiler tek başına tanı koymak için '
              'yeterli değildir. Bu içerik yalnızca '
              'eğitim amacıyla sunulmaktadır.',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),

      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}
