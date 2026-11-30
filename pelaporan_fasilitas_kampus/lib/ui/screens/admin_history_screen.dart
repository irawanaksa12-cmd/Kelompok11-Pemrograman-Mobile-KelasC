import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/app_state.dart';
import '../widgets/report_card.dart';
import 'report_detail_screen.dart';
class AdminHistoryScreen extends StatelessWidget { const AdminHistoryScreen({super.key}); @override Widget build(BuildContext context) { final reports = context.watch<AppState>().reports.where((r) => r.status == 'Selesai' || r.status == 'Ditolak').toList(); return Scaffold(appBar: AppBar(title: const Text('Riwayat Penanganan')), body: ListView(padding: const EdgeInsets.all(16), children: [Text('${reports.length} laporan telah ditangani', style: const TextStyle(color: Color(0xFF718096))), const SizedBox(height: 12), ...reports.map((r) => ReportCard(report: r, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ReportDetailScreen(report: r, adminMode: true))))) ])); } }
