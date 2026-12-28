import 'package:flutter/material.dart';
import 'package:syriapharmacy/core/animations/app_animations.dart';
import 'package:syriapharmacy/theme/custom_theme_colors.dart';

// Direction B (approved design): the light theme commits to the brand palette,
// so the guideline colours hold even when the server config carries the legacy blue.
ThemeData light({Color? primaryColor, Color? secondaryColor}) => ThemeData(
      fontFamily: 'IBM_Plex_Sans_Arabic',
      primaryColor: BrandColors.primary,
      brightness: Brightness.light,
      highlightColor: Colors.white,
      hintColor: BrandColors.mutedText, //Border Color
      splashColor: Colors.transparent,
      cardColor: Colors.white,

      scaffoldBackgroundColor: Colors.white,

      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: BrandColors.ink), // Text color primary
        bodyMedium: TextStyle(color: BrandColors.primary), // Text color Secondary
        bodySmall: TextStyle(color: BrandColors.mutedText), // Text color Light grey

        titleMedium: TextStyle(color: BrandColors.inkSoft),
      ),

      colorScheme: const ColorScheme.light(
        primary: BrandColors.primary, // #ED6A1D Brand Orange
        secondary: BrandColors.secondary, // #64748B Slate Gray
        tertiary: BrandColors.surfaceDeep,
        tertiaryContainer: Color(0xFFE2E8F0),
        onTertiaryContainer: Color(0xFF10B981), // Success Color
        onPrimary: Colors.white,
        surface: BrandColors.surface,
        onSecondary: Colors.white,
        error: Color(0xFFEF4444), // Danger Color
        onSecondaryContainer: BrandColors.surface,
        outline: BrandColors.secondary,
        onTertiary: BrandColors.surfaceDeep,
        shadow: Color(0xFF64748B),

        primaryContainer: Color(0xFFFFEDD5),
        secondaryContainer: Color(0xFFF1F5F9),
      ),

      pageTransitionsTheme: const PageTransitionsTheme(builders: {
        TargetPlatform.android: PremiumPageTransitionsBuilder(),
        TargetPlatform.iOS: PremiumPageTransitionsBuilder(),
        TargetPlatform.fuchsia: PremiumPageTransitionsBuilder(),
        TargetPlatform.macOS: PremiumPageTransitionsBuilder(),
        TargetPlatform.windows: PremiumPageTransitionsBuilder(),
        TargetPlatform.linux: PremiumPageTransitionsBuilder(),
      }),
    );
