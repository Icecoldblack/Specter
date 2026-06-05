import 'package:flutter/material.dart';

import '../models/tone.dart';
import '../theme/tokens.dart';

/// Per-[NotifStyle] styling for the lock-screen push and the shame overlay —
/// a direct port of the prototype's `variantTokens`.
class NotifTokens {
  const NotifTokens({
    required this.card,
    required this.blur,
    required this.fg,
    required this.sub,
    required this.iconColor,
    this.iconGradient,
    required this.iconGhost,
    this.bar,
    required this.label,
    required this.mono,
    required this.accent,
  });

  /// Push-card background.
  final Color card;
  final bool blur;

  /// Foreground + secondary text.
  final Color fg;
  final Color sub;

  /// App-icon swatch — either a solid [iconColor] or an [iconGradient].
  final Color iconColor;
  final Gradient? iconGradient;
  final Color iconGhost;

  /// Optional top accent bar on the push card.
  final Color? bar;

  final String label;
  final bool mono;
  final Color accent;

  static const _greenIcon = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF4F7A5C), SpecterColors.forestDeep],
  );

  factory NotifTokens.of(NotifStyle style) {
    switch (style) {
      case NotifStyle.haunt:
        return const NotifTokens(
          card: Color(0xDB18231C),
          blur: true,
          fg: Color(0xFFF1EEE3),
          sub: Color(0x99F1EEE3),
          iconColor: SpecterColors.forestDeep,
          iconGradient: _greenIcon,
          iconGhost: Color(0xFFDCE8D7),
          bar: SpecterColors.mint,
          label: 'SPECTER',
          mono: false,
          accent: SpecterColors.mint,
        );
      case NotifStyle.receipt:
        return const NotifTokens(
          card: SpecterColors.paper,
          blur: false,
          fg: SpecterColors.ink,
          sub: Color(0xFF7D7A6B),
          iconColor: SpecterColors.ink,
          iconGhost: SpecterColors.eggshell,
          bar: null,
          label: 'SPECTER · RECEIPT',
          mono: true,
          accent: SpecterColors.ink,
        );
      case NotifStyle.tabloid:
        return const NotifTokens(
          card: SpecterColors.paper,
          blur: false,
          fg: SpecterColors.ink,
          sub: Color(0xFF9A5340),
          iconColor: SpecterColors.clay,
          iconGhost: Colors.white,
          bar: SpecterColors.clay,
          label: 'BUSTED',
          mono: false,
          accent: SpecterColors.clay,
        );
      case NotifStyle.minimal:
        return const NotifTokens(
          card: Color(0xE6FBFAF3),
          blur: true,
          fg: SpecterColors.ink,
          sub: SpecterColors.inkSoft,
          iconColor: SpecterColors.forestDeep,
          iconGradient: _greenIcon,
          iconGhost: SpecterColors.eggshell,
          bar: null,
          label: 'Specter',
          mono: false,
          accent: SpecterColors.forest,
        );
    }
  }
}
