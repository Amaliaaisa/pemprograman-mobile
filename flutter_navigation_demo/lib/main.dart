import 'package:flutter/material.dart';
import 'home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Navigation Demo - Blue Theme',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF4A90E2), // biru utama
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF4A90E2),     // biru utama
          secondary: Color(0xFF9CC7EB),   // biru soft
          background: Color(0xFFE8F1FA),  // biru pastel lembut
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF4A90E2), // biru utama
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(20),
            ),
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF4A90E2), // biru utama
          foregroundColor: Colors.white,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
