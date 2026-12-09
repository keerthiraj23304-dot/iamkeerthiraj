import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  /// [useGoogleFonts] is false in tests so no network fetch is attempted.
  static ThemeData light({bool useGoogleFonts = true}) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.blue,
        primary: AppColors.blue,
        surface: AppColors.white,
      ),
      scaffoldBackgroundColor: AppColors.bg,
    );

    var text = base.textTheme.apply(
      bodyColor: AppColors.navy,
      displayColor: AppColors.navy,
    );
    if (useGoogleFonts) {
      final kannada = GoogleFonts.notoSansKannada().fontFamily!;
      text = GoogleFonts.interTextTheme(
        text,
      ).apply(fontFamilyFallback: [kannada]);
      text = text.copyWith(
        displayLarge: GoogleFonts.poppins(textStyle: text.displayLarge),
        displayMedium: GoogleFonts.poppins(textStyle: text.displayMedium),
        displaySmall: GoogleFonts.poppins(textStyle: text.displaySmall),
        headlineLarge: GoogleFonts.poppins(textStyle: text.headlineLarge),
        headlineMedium: GoogleFonts.poppins(textStyle: text.headlineMedium),
        headlineSmall: GoogleFonts.poppins(textStyle: text.headlineSmall),
        titleLarge: GoogleFonts.poppins(textStyle: text.titleLarge),
      );
    }

    return base.copyWith(
      textTheme: text,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.blue,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 18),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.navy,
          backgroundColor: Colors.white,
          side: const BorderSide(color: AppColors.border, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 18),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
    );
  }

  static BoxDecoration card({double radius = 24, bool hovered = false}) =>
      BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: hovered ? AppColors.blue : AppColors.border,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: hovered ? AppColors.glow : AppColors.shadow,
            blurRadius: hovered ? 34 : 26,
            offset: Offset(0, hovered ? 16 : 10),
          ),
        ],
      );
}
