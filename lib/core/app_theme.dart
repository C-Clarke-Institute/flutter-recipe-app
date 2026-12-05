import 'package:flutter/material.dart';

abstract final class AppColors {
  static const orange = Color(0xFFFF6A00);
  static const amber = Color(0xFFFFA000);
  static const ink = Color(0xFF171717);
  static const cream = Color(0xFFFCF7F4);
  static const muted = Color(0xFF797471);
  static const surface = Color(0xFFFFFBF8);
  static const line = Color(0xFFF0E8E2);
  static const gradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF9700), Color(0xFFFF5900)],
  );
  static const shadow = [
    BoxShadow(color: Color(0x14000000), blurRadius: 12, offset: Offset(0, 4)),
  ];
}

ThemeData buildAppTheme() => ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: AppColors.cream,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.orange,
  ).copyWith(primary: AppColors.orange, surface: AppColors.cream),
  fontFamily: 'Arial',
  textTheme: const TextTheme(
    headlineSmall: TextStyle(
      fontSize: 26,
      height: 1.2,
      fontWeight: FontWeight.w800,
      color: AppColors.ink,
      letterSpacing: -.7,
    ),
    titleLarge: TextStyle(
      fontSize: 23,
      fontWeight: FontWeight.w700,
      color: AppColors.ink,
      letterSpacing: -.5,
    ),
    titleMedium: TextStyle(
      fontSize: 17,
      fontWeight: FontWeight.w700,
      color: AppColors.ink,
    ),
    bodyMedium: TextStyle(fontSize: 14, height: 1.45, color: AppColors.ink),
    bodySmall: TextStyle(fontSize: 12, color: AppColors.muted),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.cream,
    foregroundColor: AppColors.ink,
    elevation: 0,
    scrolledUnderElevation: 0,
    centerTitle: true,
    titleTextStyle: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      color: AppColors.ink,
    ),
  ),
  dividerTheme: const DividerThemeData(
    color: AppColors.line,
    thickness: 1,
    space: 1,
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(foregroundColor: AppColors.orange),
  ),
);
