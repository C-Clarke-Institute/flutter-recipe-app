import 'package:flutter/material.dart';

abstract final class AppColors {
  static const orange = Color(0xFFFF6A00);
  static const ink = Color(0xFF252525);
  static const cream = Color(0xFFFFF9F4);
  static const muted = Color(0xFF77716D);
}

ThemeData buildAppTheme() => ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.cream,
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.orange),
      fontFamily: 'Arial',
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(18),
        ),
      ),
    );
