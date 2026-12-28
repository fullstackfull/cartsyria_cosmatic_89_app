import 'package:flutter/material.dart';
import 'package:syriapharmacy/core/animations/app_animations.dart';
import 'package:syriapharmacy/theme/custom_theme_colors.dart';

// Direction B (approved design): brand violet/blue replace the legacy blue pair.
Color _primaryColor = DarkBrandColors.primary;
Color _secondaryColor = DarkBrandColors.secondary;
Color _tertiaryColor = const Color(0xFF64748B);

ThemeData dark({Color? primaryColor, Color? secondaryColor}) => ThemeData(
      fontFamily: 'IBM_Plex_Sans_Arabic',
      primaryColor: _primaryColor,
      brightness: Brightness.dark,
      highlightColor: const Color(0xFF1E293B),
      hintColor: const Color(0xFF94A3B8),
      cardColor: const Color(0xFF1E293B),
      scaffoldBackgroundColor: DarkBrandColors.surface,
      splashColor: Colors.transparent,
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: Color(0xFFF8FAFC)), // Text color primary
        bodyMedium: TextStyle(color: Color(0xFFCBD5E1)), // Text color Secondary
        bodySmall: TextStyle(color: Color(0xFF94A3B8)), // Text color Light grey
      ),
      colorScheme: ColorScheme.dark(
        primary: _primaryColor, // Primary Color (#ED6A1D)
        secondary: _secondaryColor, // Secondary Color (#94A3B8)
        tertiary: _tertiaryColor,
        tertiaryContainer: const Color(0xFF334155),
        surface: const Color(0xFF1E293B),
        onPrimary: Colors.white,
        onTertiaryContainer: const Color(0xFF10B981), // Success Color
        primaryContainer: const Color(0xFFC7530E),
        onSecondaryContainer: const Color(0xFF1E293B),
        outline: DarkBrandColors.secondary,
        onTertiary: const Color(0xFF475569),
        secondaryContainer: const Color(0xFF334155),
        onSecondary: Colors.white,
        surfaceContainer: const Color(0xFF1E293B),
        error: const Color(0xFFEF4444),
        shadow: const Color(0xFF0F1B2A),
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
