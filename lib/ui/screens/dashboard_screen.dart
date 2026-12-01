import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/app_state.dart';
import '../widgets/report_card.dart';
import 'report_form_screen.dart';
import 'report_list_screen.dart';
import 'report_detail_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';
import 'admin_report_list_screen.dart';
import 'admin_history_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  @override State<DashboardScreen> createState() => _DashboardScreenState();
}
class _DashboardScreenState extends State<DashboardScreen> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final pages = state.isAdmin ? [const _AdminHome(), const AdminReportListScreen(), const NotificationScreen(), const ProfileScreen()] : [const _StudentHome(), const ReportListScreen(), const NotificationScreen(), const ProfileScreen()];
    return Scaffold(body: pages[index], bottomNavigationBar: NavigationBar(selectedIndex: index, onDestinationSelected: (v) => setState(() => index = v), destinations: const [NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Beranda'), NavigationDestination(icon: Icon(Icons.assignment_outlined), label: 'Laporan'), NavigationDestination(icon: Icon(Icons.notifications_outlined), label: 'Notifikasi'), NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profil')]));
  }
}

class _StudentHome extends StatelessWidget {
  const _StudentHome();
  @override Widget build(BuildContext context) {
    final state = context.watch<AppState>(); final mine = state.myReports;
    return SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [
      Row(children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Selamat datang,', style: TextStyle(color: Color(0xFF718096))), Text(state.userName, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800, color: Color(0xFF173B66)))])), IconButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationScreen())), icon: const Icon(Icons.notifications_none_rounded, color: Color(0xFF173B66)))]),
      const SizedBox(height: 20), Container(padding: const EdgeInsets.all(19), decoration: BoxDecoration(color: const Color(0xFF173B66), borderRadius: BorderRadius.circular(20)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Ada fasilitas kampus\nyang bermasalah?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 20)), SizedBox(height: 8), Text('Bantu kami menjaga fasilitas tetap nyaman.', style: TextStyle(color: Colors.white70)), SizedBox(height: 13), Icon(Icons.campaign_rounded, color: Colors.white, size: 30)])),
      const SizedBox(height: 17), ElevatedButton.icon(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReportFormScreen())), icon: const Icon(Icons.add), label: const Text('Buat Laporan Baru')),
      const SizedBox(height: 24), const Text('Ringkasan laporan saya', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)), const SizedBox(height: 12), Row(children: [_StatBox(label: 'Total', value: '${mine.length}', color: const Color(0xFF2878C8)), _StatBox(label: 'Diproses', value: '${mine.where((r) => r.status == 'Diproses').length}', color: const Color(0xFF2878C8)), _StatBox(label: 'Selesai', value: '${mine.where((r) => r.status == 'Selesai').length}', color: const Color(0xFF16845B))]),
      const SizedBox(height: 23), Row(children: [const Expanded(child: Text('Laporan terbaru', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16))), TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReportListScreen())), child: const Text('Lihat semua'))]),
      ...mine.take(2).map((r) => ReportCard(report: r, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ReportDetailScreen(report: r))))),
      if (mine.isEmpty) const Text('Belum ada laporan. Buat laporan pertamamu sekarang.'),
    ]));
  }
}
class _AdminHome extends StatelessWidget {
  const _AdminHome();
  @override Widget build(BuildContext context) { final s = context.watch<AppState>(); return SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [const Text('Dashboard Admin', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xFF173B66))), const SizedBox(height: 5), const Text('Pantau dan tindak lanjuti laporan fasilitas kampus.'), const SizedBox(height: 20), Wrap(spacing: 10, runSpacing: 10, children: [_StatBox(label: 'Semua laporan', value: '${s.totalReports}', color: const Color(0xFF173B66)), _StatBox(label: 'Menunggu', value: '${s.countByStatus('Menunggu')}', color: const Color(0xFFB7791F)), _StatBox(label: 'Diproses', value: '${s.countByStatus('Diproses')}', color: const Color(0xFF2878C8)), _StatBox(label: 'Selesai', value: '${s.countByStatus('Selesai')}', color: const Color(0xFF16845B))]), const SizedBox(height: 25), Row(children: [const Expanded(child: Text('Laporan terbaru', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800))), TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AdminHistoryScreen())), child: const Text('Riwayat penanganan'))]), const SizedBox(height: 10), ...s.reports.take(4).map((r) => ReportCard(report: r, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ReportDetailScreen(report: r, adminMode: true))))) ])); }
}
class _StatBox extends StatelessWidget {
  final String label, value;
  final Color color;
  const _StatBox({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) => Container(
    width: 96,
    margin: const EdgeInsets.only(right: 5),
    padding: const EdgeInsets.all(13),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
      border: Border.all(color: const Color(0xFFE8EDF3)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: TextStyle(color: color, fontSize: 21, fontWeight: FontWeight.w800)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 10, color: Color(0xFF718096))),
      ],
    ),
  );
}
