import 'package:flutter/material.dart';
import 'login_screen.dart';
class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Registrasi Mahasiswa')), body: ListView(padding: const EdgeInsets.all(22), children: [
    const Text('Buat akun mahasiswa', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)), const SizedBox(height: 8), const Text('Isi data berikut untuk menggunakan layanan pelaporan.'), const SizedBox(height: 22),
    const TextField(decoration: InputDecoration(labelText: 'Nama lengkap')), const SizedBox(height: 13), const TextField(decoration: InputDecoration(labelText: 'NIM')), const SizedBox(height: 13), const TextField(decoration: InputDecoration(labelText: 'Email mahasiswa')), const SizedBox(height: 13), const TextField(obscureText: true, decoration: InputDecoration(labelText: 'Password')), const SizedBox(height: 22),
    ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Daftar (Demo)')),
  ]));
}
