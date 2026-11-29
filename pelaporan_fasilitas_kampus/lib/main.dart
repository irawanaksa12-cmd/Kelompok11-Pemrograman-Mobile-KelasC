import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/app_state.dart';
import 'ui/screens/splash_screen.dart';

void main() => runApp(const PelaporanFasilitasApp());

class PelaporanFasilitasApp extends StatelessWidget {
  const PelaporanFasilitasApp({super.key});
  static const Color navy = Color(0xFF173B66);
  static const Color blue = Color(0xFF2878C8);
  static const Color background = Color(0xFFF5F7FA);

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) => AppState(),
    child: MaterialApp(
      title: 'Pelaporan Fasilitas Kampus', debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(seedColor: blue, primary: navy, surface: Colors.white),
        appBarTheme: const AppBarTheme(backgroundColor: background, foregroundColor: navy, elevation: 0),
        inputDecorationTheme: InputDecorationTheme(filled: true, fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: const BorderSide(color: Color(0xFFE1E7EF))),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: const BorderSide(color: Color(0xFFE1E7EF)))),
        elevatedButtonTheme: ElevatedButtonThemeData(style: ElevatedButton.styleFrom(backgroundColor: navy, foregroundColor: Colors.white, minimumSize: const Size.fromHeight(50), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)))),
      ), home: const SplashScreen(),
    ),
  );
}
