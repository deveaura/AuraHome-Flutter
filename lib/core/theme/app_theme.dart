import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'app_colors.dart';

class AppTheme {
  static const String zain = "Zain";
  static const String balooBhaijaan2 = "BalooBhaijaan2";

  static const String fontAssetPath =
      "assets/fonts/baloo_bhaijaan_2/BalooBhaijaan2-VariableFont_wght.ttf";

  static ThemeData _theme(Locale? locale) {
    return ThemeData(fontFamily: zain, useMaterial3: true);
  }

  static ThemeData lightTheme(Locale? locale) => _theme(locale).copyWith(
    brightness: Brightness.light,
    colorScheme: lightColorScheme,
    scaffoldBackgroundColor: AppColors.whiteColor,
    extensions: [
      SkeletonizerConfigData(
        effect: PulseEffect(
          from: AppColors.altoColor,
          to: AppColors.galleryColor,
        ),
      ),
    ],
  );

  static final ColorScheme lightColorScheme =
      ColorScheme.fromSeed(
        seedColor: AppColors.whiteColor,
        brightness: Brightness.light,
      ).copyWith(
        surface: AppColors.whiteColor,
        surfaceContainerHighest: AppColors.galleryColor,
        surfaceContainer: AppColors.altoColor,
        onSurface: AppColors.blackColor,
        onSurfaceVariant: AppColors.shuttleGrayColor,
        onInverseSurface: AppColors.slateGrayColor,
        primary: AppColors.claretColor,
        onPrimary: AppColors.whiteColor,
        secondary: AppColors.buccaneerColor,
        onSecondary: AppColors.whiteColor,
        tertiary: AppColors.taraweraColor,
        onTertiary: AppColors.whiteColor,
        outline: AppColors.athensGrayColor,
        shadow: AppColors.blackColor,
      );

  static ThemeData darkTheme(Locale? locale) => _theme(locale).copyWith(
    brightness: Brightness.dark,
    colorScheme: darkColorScheme,
    scaffoldBackgroundColor: AppColors.blackColor,
    extensions: [
      SkeletonizerConfigData(
        effect: PulseEffect(
          from: AppColors.shuttleGrayColor,
          to: AppColors.slateGrayColor,
        ),
      ),
    ],
  );

  // TODO: configure the dark mode color scheme as needed
  static final ColorScheme darkColorScheme = ColorScheme.fromSeed(
    seedColor: AppColors.blackColor,
    brightness: Brightness.dark,
  ).copyWith();
}
