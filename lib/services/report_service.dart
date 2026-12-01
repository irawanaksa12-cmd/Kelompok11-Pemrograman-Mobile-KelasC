import '../models/report_model.dart';

/// Sumber data dummy untuk prototype. Belum terhubung ke Firebase.
class ReportService {
  List<ReportModel> getInitialReports() => const [
    ReportModel(id: 'LAP-001', title: 'AC ruang kelas tidak dingin', category: 'AC', location: 'Gedung Informatika, Ruang 204', description: 'AC menyala tetapi tidak mengeluarkan udara dingin sejak pagi.', reporter: 'Andi Pratama', date: '29 Nov 2026', status: 'Diproses', adminNote: 'Teknisi sedang melakukan pemeriksaan.'),
    ReportModel(id: 'LAP-002', title: 'Lampu koridor mati', category: 'Lampu', location: 'Gedung Fakultas Teknik, Lantai 2', description: 'Dua lampu di koridor dekat tangga tidak menyala.', reporter: 'Nadia Putri', date: '28 Nov 2026', status: 'Menunggu'),
    ReportModel(id: 'LAP-003', title: 'Kursi kuliah patah', category: 'Meja/Kursi', location: 'Ruang Kuliah A-204', description: 'Kaki kursi bagian belakang patah dan berpotensi membahayakan.', reporter: 'Rizky Ramadhan', date: '26 Nov 2026', status: 'Selesai', adminNote: 'Kursi telah diganti.'),
    ReportModel(id: 'LAP-004', title: 'Proyektor tidak terhubung', category: 'Proyektor', location: 'Laboratorium Komputer 1', description: 'Proyektor tidak mendeteksi input HDMI.', reporter: 'Siti Rahma', date: '25 Nov 2026', status: 'Ditolak', adminNote: 'Laporan duplikat dari laporan LAP-005.'),
  ];
}
