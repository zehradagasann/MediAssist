import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class PrescriptionChecklistView extends StatefulWidget {
  const PrescriptionChecklistView({super.key});

  @override
  State<PrescriptionChecklistView> createState() =>
      _PrescriptionChecklistViewState();
}

class _PrescriptionChecklistViewState extends State<PrescriptionChecklistView> {
  static const List<String> _items = [
    'İlaç alerjisi bilgisi değerlendirildi.',
    'Mevcut ilaçlar sorgulandı.',
    'Olası ilaç etkileşimleri incelendi.',
    'Karaciğer ve böbrek fonksiyonları değerlendirildi.',
    'Yaş ve ilgili klinik özellikler incelendi.',
    'Gebelik ve emzirme durumu değerlendirildi.',
    'Kontrendikasyonlar kontrol edildi.',
    'İlacın güncel resmi ürün bilgileri incelendi.',
  ];

  final Set<int> _checkedItems = {};

  bool get _isCompleted => _checkedItems.length == _items.length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reçete Öncesi Kontroller')),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),

          children: [
            const Icon(
              Icons.fact_check_outlined,
              size: 72,
              color: AppColors.primary,
            ),

            const SizedBox(height: 20),

            const Text(
              'Güvenlik Kontrol Listesi',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Kurgusal eğitim vakasında değerlendirilen '
              'başlıkları işaretleyiniz.',
            ),

            const SizedBox(height: 20),

            Text('${_checkedItems.length} / ${_items.length} kontrol'),

            const SizedBox(height: 10),

            LinearProgressIndicator(
              value: _checkedItems.length / _items.length,
              minHeight: 8,
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(10),
            ),

            const SizedBox(height: 20),

            ...List.generate(
              _items.length,
              (index) => Card(
                child: CheckboxListTile(
                  value: _checkedItems.contains(index),

                  title: Text(_items[index]),

                  activeColor: AppColors.primary,

                  controlAffinity: ListTileControlAffinity.leading,

                  onChanged: (value) {
                    setState(() {
                      if (value == true) {
                        _checkedItems.add(index);
                      } else {
                        _checkedItems.remove(index);
                      }
                    });
                  },
                ),
              ),
            ),

            const SizedBox(height: 20),

            if (_isCompleted)
              const Card(
                child: ListTile(
                  leading: Icon(Icons.checklist, color: AppColors.primary),

                  title: Text('Kontrol listesi tamamlandı.'),

                  subtitle: Text(
                    'Bu durum reçetenin güvenli veya '
                    'uygun olduğunu doğrulamaz.',
                  ),
                ),
              ),

            const SizedBox(height: 12),

            OutlinedButton.icon(
              onPressed: () {
                setState(() {
                  _checkedItems.clear();
                });
              },

              icon: const Icon(Icons.refresh),

              label: const Text('Listeyi Sıfırla'),
            ),

            const SizedBox(height: 20),

            const Text(
              'Bu ekran eğitim amaçlı bir hatırlatma '
              'listesidir. Otomatik reçete oluşturmaz '
              've ilaç uygunluğunu doğrulamaz.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
