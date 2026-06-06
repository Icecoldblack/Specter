import 'package:flutter/material.dart';

import 'tokens.dart';

/// Type system. Hanken Grotesk for everything, Spline Sans Mono for money
/// figures (the fintech "tnum" feel from the prototype's `.mono` class).
///
/// Both families are bundled as assets (see `pubspec.yaml`) so there is no
/// runtime font fetch — the app paints with the right type on the very first
/// frame, online or off.
abstract final class SpecterText {
  /// Bundled family names, matching the `fonts:` entries in `pubspec.yaml`.
  static const String sansFamily = 'Hanken Grotesk';
  static const String monoFamily = 'Spline Sans Mono';

  /// Default UI font. Pass overrides for the bits the design varies.
  static TextStyle sans({
    double size = 15,
    FontWeight weight = FontWeight.w500,
    Color color = SpecterColors.ink,
    double? letterSpacing,
    double? height,
  }) {
    return TextStyle(
      fontFamily: sansFamily,
      fontSize: size,
      fontWeight: weight,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  /// Tabular monospace used for every dollar amount, score, and stat.
  static TextStyle mono({
    double size = 15,
    FontWeight weight = FontWeight.w600,
    Color color = SpecterColors.ink,
    double? letterSpacing,
    double? height,
  }) {
    return TextStyle(
      fontFamily: monoFamily,
      fontSize: size,
      fontWeight: weight,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }

  /// Uppercase eyebrow label (`SectionLabel`).
  static TextStyle sectionLabel({double size = 12.5, Color? color}) {
    return sans(
      size: size,
      weight: FontWeight.w700,
      color: color ?? SpecterColors.inkSoft,
      letterSpacing: 1.4,
    );
  }
}
