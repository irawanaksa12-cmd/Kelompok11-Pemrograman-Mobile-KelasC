import 'package:flutter/material.dart';

class StatusBadge extends StatelessWidget {
  final String status;
  const StatusBadge({super.key, required this.status});
  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      'Selesai' => const Color(0xFF16845B),
      'Diproses' => const Color(0xFF2878C8),
      'Ditolak' => const Color(0xFFCC4545),
      _ => const Color(0xFFB7791F),
    };
    return Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: color.withOpacity(0.10), borderRadius: BorderRadius.circular(20)),
      child: Text(status, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w700)));
  }
}
