import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'tokens.dart';

/// Type system. Hanken Grotesk for everything, Spline Sans Mono for money
/// figures (the fintech "tnum" feel from the prototype's `.mono` class).
abstract final class SpecterText {
  /// Default UI font. Pass overrides for the bits the design varies.
  static TextStyle sans({
    double size = 15,
    FontWeight weight = FontWeight.w500,
    Color color = SpecterColors.ink,
    double? letterSpacing,
    double? height,
  }) {
    return GoogleFonts.hankenGrotesk(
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
    return GoogleFonts.splineSansMono(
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
