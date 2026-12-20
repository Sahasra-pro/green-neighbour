import 'package:flutter/material.dart';

class AppColors {
  static const dark = Color(0xFF0B4D2C);
  static const mid = Color(0xFF136B3A);
  static const green = Color(0xFF1B8A47);
  static const lime = Color(0xFFB6F36B);
  static const ink = Color(0xFF12301F);
  static const bgGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF0E5A32), Color(0xFF0A3F23)],
  );
}

ThemeData buildTheme() => ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.green),
      scaffoldBackgroundColor: Colors.transparent,
      fontFamily: 'Roboto',
    );
