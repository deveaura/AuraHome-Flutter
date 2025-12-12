import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../constants/app_locals.dart';
import 'app_colors.dart';

class AppTheme {
  // static const String notoSans = "NotoSans";
  // static const String notoSansArabic = "NotoSansArabic";

  // static const String fontAssetPath =
  //     "assets/fonts/NotoSans-VariableFont_wdth,wght.ttf";

  static ThemeData _theme(Locale? locale) {
    final isArabic = locale == AppLocals.arabicLocal;

    // Get base text theme
    final baseTextTheme = isArabic
        ? GoogleFonts.notoSansArabicTextTheme()
        : GoogleFonts.notoSansTextTheme();

    // Apply fallback fonts to each text style
    final textThemeWithFallback = baseTextTheme.apply(
      fontFamilyFallback: [
        if (isArabic)
          GoogleFonts.notoSans().fontFamily!
        else
          GoogleFonts.notoSansArabic().fontFamily!,
      ],
    );

    return ThemeData(
      textTheme: textThemeWithFallback,
      fontFamily: isArabic
          ? GoogleFonts.notoSansArabic().fontFamily
          : GoogleFonts.notoSans().fontFamily,
      fontFamilyFallback: [
        if (isArabic)
          GoogleFonts.notoSans().fontFamily!
        else
          GoogleFonts.notoSansArabic().fontFamily!,
      ],
      useMaterial3: true,
    );
  }

  static ThemeData lightTheme(Locale? locale) => _theme(locale).copyWith(
    brightness: Brightness.light,
    colorScheme: lightColorScheme,
    scaffoldBackgroundColor: AppColors.cloudWhiteColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.cloudWhiteColor,
      surfaceTintColor: AppColors.cloudWhiteColor,
      foregroundColor: AppColors.blackColor,
      elevation: 0,
    ),
    extensions: [
      SkeletonizerConfigData(
        effect: PulseEffect(
          from: Colors.grey.shade300,
          to: Colors.grey.shade100,
        ),
      ),
    ],
  );

  static final ColorScheme lightColorScheme =
      ColorScheme.fromSeed(
        seedColor: AppColors.deepNavyColor,
        brightness: Brightness.light,
      ).copyWith(
        primary: AppColors.deepNavyColor,
        primaryFixedDim: AppColors.deepNavyColor,
        onPrimary: AppColors.whiteColor,
        secondary: AppColors.secureCyanColor,
        onSecondary: AppColors.blackColor,
        surface: AppColors.cloudWhiteColor,
        onSurface: AppColors.blackColor,
      );

  static ThemeData darkTheme(Locale? locale) => _theme(locale).copyWith(
    brightness: Brightness.dark,
    colorScheme: darkColorScheme,
    scaffoldBackgroundColor: AppColors.midnightColor,
    extensions: [
      SkeletonizerConfigData(
        effect: PulseEffect(
          from: Colors.grey.shade800,
          to: Colors.grey.shade600,
        ),
      ),
    ],
  );

  static final ColorScheme darkColorScheme =
      ColorScheme.fromSeed(
        seedColor: AppColors.deepNavyColor,
        brightness: Brightness.dark,
      ).copyWith(
        primary: AppColors.deepNavyColor,
        primaryFixedDim: AppColors.secureCyanColor,
        onPrimary: AppColors.whiteColor,
        secondary: AppColors.secureCyanColor,
        onSecondary: AppColors.blackColor,
        surface: AppColors.midnightColor,
        onSurface: AppColors.whiteColor,
      );
}
