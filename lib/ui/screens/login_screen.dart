import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/app_state.dart';
import 'dashboard_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(body: SafeArea(child: Center(child: SingleChildScrollView(padding: const EdgeInsets.all(26), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
    const SizedBox(height: 35), Container(width: 76, height: 76, decoration: BoxDecoration(color: const Color(0xFFE7F0FA), borderRadius: BorderRadius.circular(23)), child: const Icon(Icons.apartment_rounded, size: 40, color: Color(0xFF173B66))),
    const SizedBox(height: 22), const Text('FasilitasKampus', textAlign: TextAlign.center, style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: Color(0xFF173B66))),
    const SizedBox(height: 7), const Text('Laporkan kerusakan fasilitas kampus dengan mudah.', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFF718096))),
    const SizedBox(height: 35), const Text('Masuk ke akun', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700)), const SizedBox(height: 16),
    const TextField(decoration: InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email_outlined))), const SizedBox(height: 13), const TextField(obscureText: true, decoration: InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock_outline))),
    const SizedBox(height: 20), ElevatedButton(onPressed: () { context.read<AppState>().login(admin: false); Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const DashboardScreen())); }, child: const Text('Masuk sebagai Mahasiswa')),
    const SizedBox(height: 10), OutlinedButton(onPressed: () { context.read<AppState>().login(admin: true); Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const DashboardScreen())); }, child: const Text('Masuk sebagai Admin (Demo)')),
    const SizedBox(height: 18), Row(mainAxisAlignment: MainAxisAlignment.center, children: [const Text('Belum punya akun? '), TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen())), child: const Text('Daftar'))]),
    const SizedBox(height: 20), const Text('MODE PROTOTYPE • DATA DUMMY', textAlign: TextAlign.center, style: TextStyle(fontSize: 10, letterSpacing: 1.1, color: Color(0xFF8A97A8))),
  ])))));
}
