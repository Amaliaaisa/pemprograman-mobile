import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    fontFamily: 'Poppins',
    scaffoldBackgroundColor: Colors.white,
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightBlue),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.lightBlue[300],
      elevation: 0,
      foregroundColor: Colors.white,
    ),
  );
}
