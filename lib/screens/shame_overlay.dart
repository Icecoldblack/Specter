import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../models/tone.dart';
import '../models/transaction.dart';
import '../theme/tokens.dart';
import '../theme/typography.dart';
import '../util/format.dart';
import '../widgets/app_icon.dart';
import '../widgets/ghost.dart';
import '../widgets/notif_tokens.dart';
import '../widgets/primitives.dart';

/// The in-app full-screen shame callout. Restyles entirely by [notifStyle].
class ShameOverlay extends StatelessWidget {
  const ShameOverlay({
    super.key,
    required this.txn,
    required this.tone,
    required this.notifStyle,
    required this.onInvest,
    required this.onDismiss,
  });

  final Transaction txn;
  final ToneLevel tone;
  final NotifStyle notifStyle;
  final VoidCallback onInvest;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final dark = notifStyle == NotifStyle.haunt;
    final fg = dark ? const Color(0xFFF1EEE3) : SpecterColors.ink;
    final sub = dark ? const Color(0xA6F1EEE3) : SpecterColors.inkSoft;
    final accent = notifStyle == NotifStyle.tabloid
        ? SpecterColors.clay
        : (dark ? SpecterColors.mint : SpecterColors.forest);
    final body = txn.say(tone);

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: dark
            ? const RadialGradient(
                center: Alignment(0, -0.76),
                radius: 1.2,
                colors: [Color(0xFF2F4A37), Color(0xFF141F18)],
                stops: [0, 0.7],
              )
            : null,
        color: dark ? null : SpecterColors.eggshell,
      ),
      child: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Column(
                    children: [
                      _Shudder(
                        child: Ghost(
                          mood: txn.mood == GhostMood.proud
                              ? GhostMood.smug
                              : txn.mood,
                          size: 150,
                          color: accent,
                          float: false,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        notifStyle == NotifStyle.tabloid
                            ? 'CAUGHT RED-HANDED'
                            : 'SPECTER IS WATCHING',
                        textAlign: TextAlign.center,
                        style: SpecterText.sans(
                          size: 12.5,
                          weight: FontWeight.w800,
                          color: accent,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _BodyLine(body: body, notifStyle: notifStyle, color: fg),
                      const SizedBox(height: 22),
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          _StatChip(
                            label: 'SPENT',
                            value: money(txn.amount),
                            valueColor: fg,
                            sub: sub,
                            dark: dark,
                          ),
                          _StatChip(
                            label: 'IF INVESTED · 30Y',
                            value: money(txn.future, decimals: 0),
                            valueColor: accent,
                            sub: sub,
                            dark: dark,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(26, 0, 26, 24),
              child: Column(
                children: [
                  SpecterButton(
                    label: 'Invest ${money(txn.amount)} instead',
                    variant: notifStyle == NotifStyle.tabloid
                        ? BtnVariant.danger
                        : (dark ? BtnVariant.soft : BtnVariant.primary),
                    size: BtnSize.lg,
                    full: true,
                    icon: AppIcon(
                      SpecterIconName.invest,
                      size: 20,
                      color: notifStyle == NotifStyle.tabloid || !dark
                          ? Colors.white
                          : SpecterColors.forestDeep,
                      strokeWidth: 2.4,
                    ),
                    onPressed: onInvest,
                  ),
                  const SizedBox(height: 11),
                  GestureDetector(
                    onTap: onDismiss,
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: Text(
                        'Ignore it (cowardly)',
                        style: SpecterText.sans(
                          size: 14.5,
                          weight: FontWeight.w700,
                          color: sub,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BodyLine extends StatelessWidget {
  const _BodyLine({
    required this.body,
    required this.notifStyle,
    required this.color,
  });

  final String body;
  final NotifStyle notifStyle;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final tabloid = notifStyle == NotifStyle.tabloid;
    final receipt = notifStyle == NotifStyle.receipt;
    final style = receipt
        ? SpecterText.mono(
            size: 25,
            weight: FontWeight.w600,
            color: color,
            height: 1.22,
          )
        : SpecterText.sans(
            size: tabloid ? 30 : 25,
            weight: FontWeight.w800,
            color: color,
            letterSpacing: tabloid ? -1 : -0.5,
            height: 1.22,
          );
    return Text(body, textAlign: TextAlign.center, style: style);
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({
    required this.label,
    required this.value,
    required this.valueColor,
    required this.sub,
    required this.dark,
  });

  final String label;
  final String value;
  final Color valueColor;
  final Color sub;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: dark ? const Color(0x14FFFFFF) : SpecterColors.paper,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: dark ? const Color(0x1FFFFFFF) : SpecterColors.paperEdge,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: SpecterText.sans(
              size: 11,
              weight: FontWeight.w700,
              color: sub,
              letterSpacing: 0.5,
            ),
          ),
          Text(value, style: SpecterText.mono(size: 20, color: valueColor)),
        ],
      ),
    );
  }
}

/// One-shot decaying shake, matching the prototype's `spectreShudder`.
class _Shudder extends StatefulWidget {
  const _Shudder({required this.child});

  final Widget child;

  @override
  State<_Shudder> createState() => _ShudderState();
}

class _ShudderState extends State<_Shudder>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 600),
  )..forward();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _controller.value;
        final decay = 1 - t;
        final wave = math.sin(t * math.pi * 5);
        return Transform.translate(
          offset: Offset(wave * decay * 3, 0),
          child: Transform.rotate(
            angle: wave * decay * 0.05,
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}

/// A lock-screen push card. Receipt style gets its own dashed treatment.
class PushCard extends StatelessWidget {
  const PushCard({
    super.key,
    required this.txn,
    required this.tone,
    required this.notifStyle,
  });

  final Transaction txn;
  final ToneLevel tone;
  final NotifStyle notifStyle;

  @override
  Widget build(BuildContext context) {
    final v = NotifTokens.of(notifStyle);
    final body = txn.say(tone);

    if (notifStyle == NotifStyle.receipt) {
      return CustomPaint(
        painter: _DashedBorderPainter(
          color: const Color(0x591E2B22),
          radius: 16,
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(v.label, style: _receiptMeta(v.sub)),
                  Text('NOW', style: _receiptMeta(v.sub)),
                ],
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: _DashedLine(color: Color(0x401E2B22)),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    txn.merchant,
                    style: SpecterText.mono(
                      size: 13.5,
                      weight: FontWeight.w600,
                      color: v.fg,
                    ),
                  ),
                  Text(
                    money(txn.amount),
                    style: SpecterText.mono(
                      size: 13.5,
                      weight: FontWeight.w600,
                      color: v.fg,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'VERDICT > ',
                      style: SpecterText.mono(size: 13, color: v.sub),
                    ),
                    TextSpan(
                      text: body,
                      style: SpecterText.mono(
                        size: 13,
                        color: v.fg,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    final card = Container(
      decoration: BoxDecoration(
        color: v.card,
        borderRadius: BorderRadius.circular(22),
        border: v.bar != null
            ? Border(top: BorderSide(color: v.bar!, width: 3))
            : null,
        boxShadow: const [
          BoxShadow(
            color: Color(0x381E2B22),
            blurRadius: 30,
            offset: Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: v.iconGradient == null ? v.iconColor : null,
              gradient: v.iconGradient,
              borderRadius: BorderRadius.circular(11),
            ),
            child: GhostGlyph(size: 24, color: v.iconGhost),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Expanded(
                      child: Text(
                        v.label,
                        style: SpecterText.sans(
                          size: 14,
                          weight: FontWeight.w800,
                          color: v.fg,
                          letterSpacing:
                              notifStyle == NotifStyle.tabloid ? 0.5 : 0,
                        ),
                      ),
                    ),
                    Text(
                      'now',
                      style: SpecterText.sans(size: 12, color: v.sub),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  '${money(txn.amount)} · ${txn.merchant}',
                  style: SpecterText.sans(
                    size: 14.5,
                    weight: FontWeight.w700,
                    color: v.fg,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  body,
                  style: SpecterText.sans(
                    size: 13.5,
                    color: v.fg.withValues(
                      alpha: notifStyle == NotifStyle.haunt ? 0.92 : 0.82,
                    ),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    if (!v.blur) return card;
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: card,
      ),
    );
  }

  TextStyle _receiptMeta(Color color) => SpecterText.mono(
        size: 11,
        weight: FontWeight.w500,
        color: color,
        letterSpacing: 1,
      );
}

class _DashedLine extends StatelessWidget {
  const _DashedLine({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 1,
      width: double.infinity,
      child: CustomPaint(painter: _DashedBorderPainter(color: color, line: true)),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  _DashedBorderPainter({
    required this.color,
    this.radius = 0,
    this.line = false,
  });

  final Color color;
  final double radius;
  final bool line;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = line ? 1 : 1.5;

    final Path path;
    if (line) {
      path = Path()
        ..moveTo(0, size.height / 2)
        ..lineTo(size.width, size.height / 2);
    } else {
      path = Path()
        ..addRRect(
          RRect.fromRectAndRadius(
            Offset.zero & size,
            Radius.circular(radius),
          ),
        );
    }

    const dash = 5.0, gap = 4.0;
    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        canvas.drawPath(
          metric.extractPath(distance, distance + dash),
          paint,
        );
        distance += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBorderPainter old) =>
      old.color != color || old.radius != radius || old.line != line;
}
