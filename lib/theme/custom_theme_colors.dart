import 'package:flutter/material.dart';

/// The approved brand palette for Cart Syria.
/// Primary Brand Colors:
/// - Dark Navy / Ink: #0F1B2A
/// - Vibrant Orange: #ED6A1D
/// - Slate Gray: #64748B
class BrandColors {
  BrandColors._();

  // Primary colors (#ED6A1D - Brand Orange)
  static const Color primary = Color(0xFFED6A1D);
  static const Color primaryDark = Color(0xFFC7530E);
  static const Color primaryLight = Color(0xFFFF8B4A);

  // Secondary & Slate colors (#64748B - Slate Gray)
  static const Color secondary = Color(0xFF64748B);
  static const Color secondaryDark = Color(0xFF475569);
  static const Color secondaryLight = Color(0xFF94A3B8);

  // Color aliases for backwards compatibility & component UI
  static const Color blue = Color(0xFF64748B);
  static const Color magenta = Color(0xFFED6A1D);
  static const Color accent = Color(0xFFED6A1D);
  static const Color accentDark = Color(0xFFC7530E);
  static const Color accentLight = Color(0xFFFF8B4A);

  // Neutral & Surface colors (#0F1B2A - Deep Navy)
  static const Color ink = Color(0xFF0F1B2A);
  static const Color inkSoft = Color(0xFF1E293B);
  static const Color surface = Color(0xFFF8FAFC);
  static const Color surfaceDeep = Color(0xFFF1F5F9);
  static const Color mutedText = Color(0xFF64748B);
  static const Color star = Color(0xFFF5A623);
  static const Color hairline = Color(0x1F0F1B2A);

  // Additional brand palette accents
  static const Color coral = Color(0xFFFFB366);
  static const Color teal = Color(0xFF10B981);
  static const Color purple = Color(0xFF0F1B2A);
  static const Color pink = Color(0xFFED6A1D);
  static const Color rose = Color(0xFFE84D5D);
}

/// Dark mode specific colors for enhanced contrast and premium look
class DarkBrandColors {
  DarkBrandColors._();

  static const Color primary = Color(0xFFED6A1D);
  static const Color primaryDark = Color(0xFFC7530E);
  static const Color primaryLight = Color(0xFFFF9E66);

  static const Color secondary = Color(0xFF94A3B8);
  static const Color secondaryDark = Color(0xFF64748B);
  static const Color secondaryLight = Color(0xFFCBD5E1);

  static const Color blue = Color(0xFF94A3B8);
  static const Color magenta = Color(0xFFED6A1D);

  static const Color ink = Color(0xFFF8FAFC);
  static const Color inkSoft = Color(0xFFCBD5E1);
  static const Color surface = Color(0xFF0F1B2A);
  static const Color surfaceDeep = Color(0xFF1E293B);
  static const Color mutedText = Color(0xFF94A3B8);
  static const Color hairline = Color(0x1AFFFFFF);
}

/// The approved gradients from the brand guidelines.
class BrandGradients {
  BrandGradients._();

  /// Primary gradient: Orange → Light Orange accent
  static const LinearGradient primary = LinearGradient(
    begin: Alignment(-0.64, -0.77),
    end: Alignment(0.64, 0.77),
    colors: [Color(0xFFED6A1D), Color(0xFFED6A1D)],
  );

  /// Flash strip: Orange → Deep Navy
  static const LinearGradient flash = LinearGradient(
    begin: AlignmentDirectional.centerStart,
    end: AlignmentDirectional.centerEnd,
    colors: [Color(0xFFED6A1D), Color(0xFF0F1B2A)],
  );

  /// Campaign background: Deep Navy → Slate Navy
  static const LinearGradient campaign = LinearGradient(
    begin: Alignment(-0.42, -0.91),
    end: Alignment(0.42, 0.91),
    colors: [Color(0xFF0F1B2A), Color(0xFF1E293B), Color(0xFF334155)],
    stops: [0.0, 0.45, 0.85],
  );

  /// Dark mode gradients
  static const LinearGradient primaryDark = LinearGradient(
    begin: Alignment(-0.64, -0.77),
    end: Alignment(0.64, 0.77),
    colors: [Color(0xFFED6A1D), Color(0xFFED6A1D)],
  );

  static const LinearGradient flashDark = LinearGradient(
    begin: AlignmentDirectional.centerStart,
    end: AlignmentDirectional.centerEnd,
    colors: [Color(0xFFED6A1D), Color(0xFF1E293B)],
  );

  static const LinearGradient campaignDark = LinearGradient(
    begin: Alignment(-0.42, -0.91),
    end: Alignment(0.42, 0.91),
    colors: [Color(0xFF0F1B2A), Color(0xFF1E293B), Color(0xFF0F1B2A)],
    stops: [0.0, 0.45, 0.85],
  );
}
