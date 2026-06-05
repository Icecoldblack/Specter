import 'package:flutter/material.dart';

/// Specter's design tokens — a direct port of the `:root` custom properties in
/// the original prototype. Eggshell + forest green, with clay/gold accents that
/// only surface as the ghost gets angry.
abstract final class SpecterColors {
  // Surfaces
  static const eggshell = Color(0xFFF4F1E8);
  static const eggshell2 = Color(0xFFECE7D8);
  static const paper = Color(0xFFFBFAF3);
  static const paperEdge = Color(0xFFE4DECB);
  static const stage = Color(0xFFD8D4C6);

  // Forest / greens
  static const ink = Color(0xFF1E2B22);
  static const inkSoft = Color(0xFF5A6A5E);
  static const forest = Color(0xFF3F6B4F);
  static const forestDeep = Color(0xFF2A4A37);
  static const sage = Color(0xFF6E9B79);
  static const mint = Color(0xFFA9CBAE);
  static const mintWash = Color(0xFFDCE8D7);

  // Escalation accents (used sparingly as the ghost gets angry)
  static const clay = Color(0xFFB0563B);
  static const clayWash = Color(0xFFF0DCD2);
  static const gold = Color(0xFFB98F37);
}

/// Corner radii from the prototype's `--r-*` tokens.
abstract final class SpecterRadii {
  static const lg = 30.0;
  static const md = 22.0;
  static const sm = 14.0;
}

/// Card + popover shadows (`--shadow-card`, `--shadow-pop`).
abstract final class SpecterShadows {
  static const card = <BoxShadow>[
    BoxShadow(color: Color(0x0A1E2B22), blurRadius: 2, offset: Offset(0, 1)),
    BoxShadow(color: Color(0x0F1E2B22), blurRadius: 24, offset: Offset(0, 8)),
  ];

  static const pop = <BoxShadow>[
    BoxShadow(color: Color(0x2E1E2B22), blurRadius: 40, offset: Offset(0, 12)),
  ];
}
