import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/app_state.dart';
import 'map_picker_screen.dart';
import 'photo_upload_screen.dart';

class ReportFormScreen extends StatefulWidget { const ReportFormScreen({super.key}); @override State<ReportFormScreen> createState() => _ReportFormScreenState(); }
class _ReportFormScreenState extends State<ReportFormScreen> {
  final title = TextEditingController(); final description = TextEditingController(); String category = 'AC'; String location = 'Pilih lokasi fasilitas'; bool photoAdded = false;
  @override void dispose() { title.dispose(); description.dispose(); super.dispose(); }
  @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Buat Laporan')), body: ListView(padding: const EdgeInsets.all(20), children: [
    const Text('Ceritakan masalah fasilitas', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF173B66))), const SizedBox(height: 6), const Text('Lengkapi informasi agar petugas dapat menindaklanjuti laporan.'), const SizedBox(height: 20),
    const Text('Judul laporan'), const SizedBox(height: 7), TextField(controller: title, decoration: const InputDecoration(hintText: 'Contoh: AC ruang kelas tidak dingin')), const SizedBox(height: 15),
    const Text('Kategori kerusakan'), const SizedBox(height: 7), DropdownButtonFormField<String>(value: category, items: ['AC','Lampu','Meja/Kursi','Proyektor','Toilet','Lainnya'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(), onChanged: (v) => setState(() => category = v ?? 'AC')), const SizedBox(height: 15),
    const Text('Lokasi fasilitas'), const SizedBox(height: 7), OutlinedButton.icon(onPressed: () async { final v = await Navigator.push<String>(context, MaterialPageRoute(builder: (_) => const MapPickerScreen())); if (v != null) setState(() => location = v); }, icon: const Icon(Icons.location_on_outlined), label: Text(location, maxLines: 1, overflow: TextOverflow.ellipsis)), const SizedBox(height: 15),
    const Text('Foto kerusakan'), const SizedBox(height: 7), InkWell(onTap: () async { final result = await Navigator.push<bool>(context, MaterialPageRoute(builder: (_) => const PhotoUploadScreen())); if (result != null) setState(() => photoAdded = result); }, child: Container(height: 112, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0xFFD8E1EB))), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(photoAdded ? Icons.check_circle : Icons.add_a_photo_outlined, color: const Color(0xFF2878C8), size: 27), const SizedBox(height: 7), Text(photoAdded ? 'Foto dummy berhasil ditambahkan' : 'Ketuk untuk menambahkan foto'), const Text('Simulasi unggah foto pada prototype', style: TextStyle(fontSize: 10, color: Colors.grey))]))), const SizedBox(height: 15),
    const Text('Deskripsi kerusakan'), const SizedBox(height: 7), TextField(controller: description, maxLines: 4, decoration: const InputDecoration(hintText: 'Jelaskan kondisi kerusakan secara singkat...')), const SizedBox(height: 22),
    ElevatedButton(onPressed: () { if (title.text.trim().isEmpty || description.text.trim().isEmpty || location.startsWith('Pilih')) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Lengkapi judul, lokasi, dan deskripsi.'))); return; } context.read<AppState>().addReport(title: title.text.trim(), category: category, location: location, description: description.text.trim()); Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Laporan dummy berhasil dikirim.'))); }, child: const Text('Kirim Laporan')),
  ]));
}
