import 'package:flutter/material.dart';

import '../theme/tokens.dart';
import '../theme/typography.dart';
import 'app_icon.dart';

enum BtnVariant { primary, dark, ghost, soft, danger, quiet }

enum BtnSize { sm, md, lg }

/// The prototype's `Btn`: a pill button with six variants, three sizes, and a
/// little press-scale. The `primary` variant follows the live accent colour
/// (wired through the theme's primary).
class SpecterButton extends StatefulWidget {
  const SpecterButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = BtnVariant.primary,
    this.size = BtnSize.md,
    this.full = false,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final BtnVariant variant;
  final BtnSize size;
  final bool full;
  final Widget? icon;

  @override
  State<SpecterButton> createState() => _SpecterButtonState();
}

class _SpecterButtonState extends State<SpecterButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    final (padding, fontSize, radius) = switch (widget.size) {
      BtnSize.sm => (
          const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          14.0,
          12.0,
        ),
      BtnSize.md => (
          const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
          16.0,
          16.0,
        ),
      BtnSize.lg => (
          const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
          17.0,
          18.0,
        ),
    };

    final (background, foreground, border, shadow) = switch (widget.variant) {
      BtnVariant.primary => (
          accent,
          Colors.white,
          null,
          <BoxShadow>[
            BoxShadow(
              color: accent.withValues(alpha: 0.45),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
      BtnVariant.dark => (
          SpecterColors.forestDeep,
          SpecterColors.eggshell,
          null,
          null,
        ),
      BtnVariant.ghost => (
          Colors.transparent,
          SpecterColors.forestDeep,
          Border.all(color: const Color(0x402A4A37), width: 1.5),
          null,
        ),
      BtnVariant.soft => (
          SpecterColors.mintWash,
          SpecterColors.forestDeep,
          null,
          null,
        ),
      BtnVariant.danger => (SpecterColors.clay, Colors.white, null, null),
      BtnVariant.quiet => (
          Colors.transparent,
          SpecterColors.inkSoft,
          null,
          null,
        ),
    };

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onPressed,
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1,
        duration: const Duration(milliseconds: 120),
        child: Container(
          width: widget.full ? double.infinity : null,
          padding: padding,
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(radius),
            border: border,
            boxShadow: shadow,
          ),
          child: Row(
            mainAxisSize: widget.full ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.icon != null) ...[
                widget.icon!,
                const SizedBox(width: 9),
              ],
              Flexible(
                child: Text(
                  widget.label,
                  textAlign: TextAlign.center,
                  style: SpecterText.sans(
                    size: fontSize,
                    weight: FontWeight.w700,
                    color: foreground,
                    letterSpacing: -0.2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The prototype's `Card` — paper surface, soft edge, card shadow.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.color = SpecterColors.paper,
    this.border = true,
    this.gradient,
    this.onTap,
  });

  final Widget child;
  final EdgeInsets padding;
  final Color color;
  final bool border;
  final Gradient? gradient;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final card = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: gradient == null ? color : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(SpecterRadii.md),
        border: border
            ? Border.all(color: SpecterColors.paperEdge)
            : null,
        boxShadow: SpecterShadows.card,
      ),
      child: child,
    );
    if (onTap == null) return card;
    return GestureDetector(onTap: onTap, child: card);
  }
}

/// A small uppercase pill (`Tag`).
class Tag extends StatelessWidget {
  const Tag({
    super.key,
    required this.label,
    this.color = SpecterColors.forest,
    this.background = SpecterColors.mintWash,
    this.icon,
  });

  final String label;
  final Color color;
  final Color background;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[icon!, const SizedBox(width: 5)],
          Text(
            label.toUpperCase(),
            style: SpecterText.sans(
              size: 11.5,
              weight: FontWeight.w700,
              color: color,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}

/// Uppercase eyebrow label (`SectionLabel`).
class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key, this.size = 12.5, this.color});

  final String text;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: SpecterText.sectionLabel(size: size, color: color),
    );
  }
}

/// Large screen header with optional subtitle + trailing widget (`AppHeader`).
class AppHeader extends StatelessWidget {
  const AppHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 6, 22, 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (subtitle != null) ...[
                  Text(
                    subtitle!,
                    style: SpecterText.sans(
                      size: 13,
                      weight: FontWeight.w600,
                      color: SpecterColors.inkSoft,
                    ),
                  ),
                  const SizedBox(height: 2),
                ],
                Text(
                  title,
                  style: SpecterText.sans(
                    size: 30,
                    weight: FontWeight.w800,
                    letterSpacing: -0.8,
                    height: 1,
                  ),
                ),
              ],
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

/// A compact header affordance — a paper pill (with optional label) or an
/// icon-only circle when [label] is null. Used for the settings gear and the
/// home screen's "Lock screen" preview.
class HeaderButton extends StatelessWidget {
  const HeaderButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.label,
  });

  final SpecterIconName icon;
  final VoidCallback onTap;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final box = BoxDecoration(
      color: SpecterColors.paper,
      borderRadius: BorderRadius.circular(label == null ? 999 : 14),
      border: Border.all(color: SpecterColors.paperEdge),
    );
    return GestureDetector(
      onTap: onTap,
      child: label == null
          ? Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: box,
              child: AppIcon(icon, size: 19, color: SpecterColors.inkSoft),
            )
          : Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: box,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppIcon(icon, size: 16, color: SpecterColors.inkSoft),
                  const SizedBox(width: 6),
                  Text(
                    label!,
                    style: SpecterText.sans(
                      size: 12.5,
                      weight: FontWeight.w700,
                      color: SpecterColors.inkSoft,
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
