import 'package:flutter/material.dart';
import 'theme/app_theme.dart';

// Import halaman yang benar
import 'pages/home_page.dart';
import 'pages/identity_page.dart';
import 'pages/questionnaire_page.dart';
import 'pages/result_page.dart';

void main() {
  runApp(const CampusFeedbackApp());
}

class CampusFeedbackApp extends StatelessWidget {
  const CampusFeedbackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/form': (context) => const IdentityPage(),
        '/kuisioner': (context) => const QuestionnairePage(),
        '/result': (context) => const ResultPage(),
      },
    );
  }
}
