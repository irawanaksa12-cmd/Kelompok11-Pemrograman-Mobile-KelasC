
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'services/app_state.dart';
import 'ui/screens/splash_screen.dart';

void main() {
  runApp(const PelaporanFasilitasApp());
}

class PelaporanFasilitasApp extends StatelessWidget {
  const PelaporanFasilitasApp({super.key});

  static const Color navy = Color(0xFF173B66);
  static const Color blue = Color(0xFF2878C8);
  static const Color background = Color(0xFFF5F7FA);

  // LIGHT THEME
  ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: background,

      colorScheme: ColorScheme.fromSeed(
        seedColor: blue,
        brightness: Brightness.light,
        primary: navy,
        surface: Colors.white,
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        foregroundColor: navy,
        elevation: 0,
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: const BorderSide(
            color: Color(0xFFE1E7EF),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: const BorderSide(
            color: Color(0xFFE1E7EF),
          ),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: navy,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(13),
          ),
        ),
      ),
    );
  }

  // DARK THEME
  ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0xFF121820),

      colorScheme: ColorScheme.fromSeed(
        seedColor: blue,
        brightness: Brightness.dark,
        primary: const Color(0xFF80B7F5),
        surface: const Color(0xFF1E2936),
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF121820),
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      cardTheme: const CardThemeData(
        color: Color(0xFF1E2936),
        elevation: 0,
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF1E2936),
        hintStyle: const TextStyle(
          color: Colors.white54,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: const BorderSide(
            color: Color(0xFF38485B),
          ),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2878C8),
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(13),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppState(),

      child: Consumer<AppState>(
        builder: (context, appState, child) {
          return MaterialApp(
            title: 'Pelaporan Fasilitas Kampus',
            debugShowCheckedModeBanner: false,

            theme: lightTheme,
            darkTheme: darkTheme,

            themeMode: appState.isDarkMode
                ? ThemeMode.dark
                : ThemeMode.light,

            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}
