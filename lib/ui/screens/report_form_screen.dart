
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../services/app_state.dart';
import 'photo_upload_screen.dart';

class ReportFormScreen extends StatefulWidget {
  const ReportFormScreen({super.key});

  @override
  State<ReportFormScreen> createState() =>
      _ReportFormScreenState();
}

class _ReportFormScreenState extends State<ReportFormScreen> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final locationController = TextEditingController();

  String category = 'AC';

  bool photoAdded = false;

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    locationController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Buat Laporan'),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),

        children: [
          // JUDUL HALAMAN
          Text(
            'Ceritakan masalah fasilitas',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: colors.primary,
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            'Lengkapi informasi agar petugas dapat menindaklanjuti laporan.',
          ),

          const SizedBox(height: 20),

          // JUDUL LAPORAN
          const Text('Judul laporan'),

          const SizedBox(height: 7),

          TextField(
            controller: titleController,
            decoration: const InputDecoration(
              hintText: 'Contoh: AC ruang kelas tidak dingin',
            ),
          ),

          const SizedBox(height: 15),

          // KATEGORI KERUSAKAN
          const Text('Kategori kerusakan'),

          const SizedBox(height: 7),

          DropdownButtonFormField<String>(
            value: category,

            items: [
              'AC',
              'Lampu',
              'Meja/Kursi',
              'Proyektor',
              'Toilet',
              'Lainnya',
            ].map((item) {
              return DropdownMenuItem(
                value: item,
                child: Text(item),
              );
            }).toList(),

            onChanged: (value) {
              setState(() {
                category = value ?? 'AC';
              });
            },
          ),

          const SizedBox(height: 15),

          // LOKASI FASILITAS MANUAL
          const Text('Lokasi fasilitas'),

          const SizedBox(height: 7),

          TextField(
            controller: locationController,
            maxLines: 2,

            decoration: const InputDecoration(
              hintText:
                  'Contoh: Lantai 2, depan Laboratorium Jaringan',

              prefixIcon: Icon(
                Icons.location_on_outlined,
              ),

              alignLabelWithHint: true,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            'Masukkan lokasi fasilitas secara spesifik dan jelas.',
            style: TextStyle(
              fontSize: 11,
              color: colors.onSurfaceVariant,
            ),
          ),

          const SizedBox(height: 15),

          // FOTO KERUSAKAN
          const Text('Foto kerusakan'),

          const SizedBox(height: 7),

          InkWell(
            onTap: () async {
              final result = await Navigator.push<bool>(
                context,
                MaterialPageRoute(
                  builder: (_) => const PhotoUploadScreen(),
                ),
              );

              if (result != null) {
                setState(() {
                  photoAdded = result;
                });
              }
            },

            child: Container(
              height: 112,

              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: colors.outlineVariant,
                ),
              ),

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Icon(
                    photoAdded
                        ? Icons.check_circle
                        : Icons.add_a_photo_outlined,

                    color: colors.primary,
                    size: 27,
                  ),

                  const SizedBox(height: 7),

                  Text(
                    photoAdded
                        ? 'Foto dummy berhasil ditambahkan'
                        : 'Ketuk untuk menambahkan foto',
                  ),

                  const Text(
                    'Simulasi unggah foto pada prototype',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 15),

          // DESKRIPSI KERUSAKAN
          const Text('Deskripsi kerusakan'),

          const SizedBox(height: 7),

          TextField(
            controller: descriptionController,
            maxLines: 4,

            decoration: const InputDecoration(
              hintText:
                  'Jelaskan kondisi kerusakan secara singkat...',
            ),
          ),

          const SizedBox(height: 22),

          // TOMBOL KIRIM LAPORAN
          ElevatedButton(
            onPressed: () {
              // VALIDASI INPUT
              if (titleController.text.trim().isEmpty ||
                  locationController.text.trim().isEmpty ||
                  descriptionController.text.trim().isEmpty) {

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Lengkapi judul, lokasi, dan deskripsi.',
                    ),
                  ),
                );

                return;
              }

              // SIMPAN LAPORAN
              context.read<AppState>().addReport(
                title: titleController.text.trim(),
                category: category,
                location: locationController.text.trim(),
                description: descriptionController.text.trim(),
              );

              // KEMBALI KE HALAMAN SEBELUMNYA
              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Laporan dummy berhasil dikirim.',
                  ),
                ),
              );
            },

            child: const Text('Kirim Laporan'),
          ),
        ],
      ),
    );
  }
}
