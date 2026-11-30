import 'package:flutter/material.dart';

class PhotoUploadScreen extends StatefulWidget {
  const PhotoUploadScreen({super.key});
  @override
  State<PhotoUploadScreen> createState() => _PhotoUploadScreenState();
}

class _PhotoUploadScreenState extends State<PhotoUploadScreen> {
  bool selected = false;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Upload Foto Kerusakan')),
    body: Padding(
      padding: const EdgeInsets.all(22),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Text('Tambahkan bukti foto', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF173B66))),
        const SizedBox(height: 8),
        const Text('Foto membantu petugas memahami kondisi fasilitas.'),
        const SizedBox(height: 24),
        Expanded(child: InkWell(onTap: () => setState(() => selected = !selected), child: Container(
          decoration: BoxDecoration(color: const Color(0xFFEAF1F7), borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFD5E0EA))),
          child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(selected ? Icons.check_circle : Icons.add_a_photo_outlined, size: 54, color: const Color(0xFF2878C8)),
            const SizedBox(height: 12), Text(selected ? 'Foto contoh dipilih' : 'Ketuk untuk memilih foto'),
            const SizedBox(height: 5), const Text('Simulasi galeri/kamera • belum mengakses perangkat', style: TextStyle(fontSize: 10, color: Color(0xFF718096))),
          ])),
        ))),
        const SizedBox(height: 18),
        ElevatedButton(onPressed: () => Navigator.pop(context, selected), child: const Text('Gunakan Foto')),
      ]),
    ),
  );
}
