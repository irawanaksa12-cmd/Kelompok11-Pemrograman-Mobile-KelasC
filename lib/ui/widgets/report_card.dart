import 'package:flutter/material.dart';
import '../../models/report_model.dart';
import 'status_badge.dart';

class ReportCard extends StatelessWidget {
  final ReportModel report;
  final VoidCallback onTap;
  const ReportCard({super.key, required this.report, required this.onTap});
  @override
  Widget build(BuildContext context) => Card(elevation: 0, color: Colors.white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: const BorderSide(color: Color(0xFFE8EDF3))),
    child: InkWell(borderRadius: BorderRadius.circular(16), onTap: onTap, child: Padding(padding: const EdgeInsets.all(15), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [Expanded(child: Text(report.id, style: const TextStyle(color: Color(0xFF718096), fontSize: 11, fontWeight: FontWeight.w600))), StatusBadge(status: report.status)]),
      const SizedBox(height: 9), Text(report.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: Color(0xFF1C2D42))),
      const SizedBox(height: 7), Row(children: [const Icon(Icons.location_on_outlined, size: 15, color: Color(0xFF718096)), const SizedBox(width: 4), Expanded(child: Text(report.location, style: const TextStyle(fontSize: 12, color: Color(0xFF718096))))]),
      const SizedBox(height: 8), Row(children: [Text(report.category, style: const TextStyle(fontSize: 11, color: Color(0xFF2878C8), fontWeight: FontWeight.w600)), const Spacer(), Text(report.date, style: const TextStyle(fontSize: 11, color: Color(0xFF718096)))]),
    ]))));
}
