import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/tokens.dart';

/// The five expressive moods Specter cycles through as your finances rise and
/// fall — proud → neutral → smug → disappointed → furious.
enum GhostMood { neutral, smug, proud, disappointed, furious }

/// Maps a 0–100 Specter Score to the ghost's mood. Higher = more responsible.
GhostMood moodForScore(int score) {
  if (score >= 80) return GhostMood.proud;
  if (score >= 60) return GhostMood.neutral;
  if (score >= 40) return GhostMood.smug;
  if (score >= 22) return GhostMood.disappointed;
  return GhostMood.furious;
}

/// Specter — a geometric ghost mascot, drawn from the prototype's inline SVG.
///
/// The artwork lives in a 100×116 coordinate space; everything scales from
/// [size] (the rendered width). When [float] is true it bobs gently, matching
/// the original `spectreFloat` keyframes.
class Ghost extends StatefulWidget {
  const Ghost({
    super.key,
    this.mood = GhostMood.neutral,
    this.size = 120,
    this.color = SpecterColors.forest,
    this.face = SpecterColors.eggshell,
    this.float = true,
    this.tilt = 0,
  });

  final GhostMood mood;
  final double size;
  final Color color;
  final Color face;
  final bool float;

  /// Rotation in degrees.
  final double tilt;

  @override
  State<Ghost> createState() => _GhostState();
}

class _GhostState extends State<Ghost> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    // Created eagerly (not lazily) so dispose() never has to build a ticker on
    // a deactivated element — which happens for non-floating ghosts.
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4500),
    );
    if (widget.float) _controller.repeat();
  }

  @override
  void didUpdateWidget(Ghost oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.float && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.float && _controller.isAnimating) {
      _controller
        ..stop()
        ..value = 0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = widget.size * 116 / 100;
    final painter = _GhostPainter(
      mood: widget.mood,
      color: widget.color,
      face: widget.face,
    );

    Widget art = SizedBox(
      width: widget.size,
      height: height,
      child: CustomPaint(painter: painter),
    );

    if (widget.tilt != 0) {
      art = Transform.rotate(angle: widget.tilt * math.pi / 180, child: art);
    }

    if (!widget.float) return art;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        // 0 → -7 → 0 over the cycle, matching the CSS keyframes.
        final dy = -7 * math.sin(_controller.value * math.pi);
        return Transform.translate(offset: Offset(0, dy), child: child);
      },
      child: art,
    );
  }
}

class _GhostPainter extends CustomPainter {
  _GhostPainter({required this.mood, required this.color, required this.face});

  final GhostMood mood;
  final Color color;
  final Color face;

  @override
  void paint(Canvas canvas, Size size) {
    // Everything below is authored in the original 100-wide SVG space.
    canvas.scale(size.width / 100);

    // Soft drop shadow under the ghost.
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(50, 112), width: 52, height: 10),
      Paint()..color = const Color(0x241E2B22),
    );

    // Body.
    final body = Path()
      ..moveTo(50, 8)
      ..cubicTo(30, 8, 14, 25, 14, 46)
      ..lineTo(14, 96)
      ..quadraticBezierTo(23, 108, 32, 96)
      ..quadraticBezierTo(41, 108, 50, 96)
      ..quadraticBezierTo(59, 108, 68, 96)
      ..quadraticBezierTo(77, 108, 86, 96)
      ..lineTo(86, 46)
      ..cubicTo(86, 25, 70, 8, 50, 8)
      ..close();
    canvas.drawPath(body, Paint()..color = color);

    _paintFace(canvas);
  }

  void _paintFace(Canvas canvas) {
    final fill = Paint()..color = face;
    Paint stroke(double width) => Paint()
      ..color = face
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    const eL = 38.0, eR = 62.0, eY = 50.0;

    void eye(double cx, double cy, double rx, double ry) {
      canvas.drawOval(
        Rect.fromCenter(center: Offset(cx, cy), width: rx * 2, height: ry * 2),
        fill,
      );
    }

    switch (mood) {
      case GhostMood.neutral:
        eye(eL, eY, 5.6, 7.4);
        eye(eR, eY, 5.6, 7.4);

      case GhostMood.smug:
        eye(eL, eY, 5.6, 7.4);
        eye(eR, eY, 5.6, 7.4);
        // Half-lidded: body-coloured lids over the top of each eye.
        final lid = Paint()..color = color;
        canvas.drawRect(const Rect.fromLTWH(31, 41, 14, 9), lid);
        canvas.drawRect(const Rect.fromLTWH(55, 41, 14, 9), lid);
        final mouth = Path()
          ..moveTo(40, 70)
          ..quadraticBezierTo(49, 77, 59, 71);
        canvas.drawPath(mouth, stroke(3));

      case GhostMood.proud:
        final eyeL = Path()
          ..moveTo(32, 51)
          ..quadraticBezierTo(38, 43, 44, 51);
        final eyeR = Path()
          ..moveTo(56, 51)
          ..quadraticBezierTo(62, 43, 68, 51);
        canvas.drawPath(eyeL, stroke(3.4));
        canvas.drawPath(eyeR, stroke(3.4));
        final mouth = Path()
          ..moveTo(37, 67)
          ..quadraticBezierTo(50, 77, 63, 67);
        canvas.drawPath(mouth, stroke(3.2));

      case GhostMood.disappointed:
        eye(eL, eY + 1, 4.8, 6);
        eye(eR, eY + 1, 4.8, 6);
        final browL = Path()
          ..moveTo(31, 39)
          ..quadraticBezierTo(38, 36, 44, 40);
        final browR = Path()
          ..moveTo(69, 39)
          ..quadraticBezierTo(62, 36, 56, 40);
        canvas.drawPath(browL, stroke(2.6));
        canvas.drawPath(browR, stroke(2.6));
        final mouth = Path()
          ..moveTo(39, 72)
          ..quadraticBezierTo(50, 64, 61, 72);
        canvas.drawPath(mouth, stroke(3));

      case GhostMood.furious:
        eye(eL, eY + 1, 5, 6.4);
        eye(eR, eY + 1, 5, 6.4);
        final browL = Path()
          ..moveTo(30, 38)
          ..lineTo(43, 45);
        final browR = Path()
          ..moveTo(70, 38)
          ..lineTo(57, 45);
        canvas.drawPath(browL, stroke(3));
        canvas.drawPath(browR, stroke(3));
        final mouth = Path()
          ..moveTo(40, 73)
          ..quadraticBezierTo(50, 66, 60, 73);
        canvas.drawPath(mouth, stroke(3.2));
    }
  }

  @override
  bool shouldRepaint(_GhostPainter old) =>
      old.mood != mood || old.color != color || old.face != face;
}

/// A tiny eyes-only ghost glyph for app-icon contexts (push cards, etc.).
class GhostGlyph extends StatelessWidget {
  const GhostGlyph({super.key, this.size = 22, this.color = Colors.white});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size * 116 / 100,
      child: CustomPaint(painter: _GlyphPainter(color)),
    );
  }
}

class _GlyphPainter extends CustomPainter {
  _GlyphPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 100);
    final body = Path()
      ..moveTo(50, 8)
      ..cubicTo(30, 8, 14, 25, 14, 46)
      ..lineTo(14, 96)
      ..quadraticBezierTo(23, 108, 32, 96)
      ..quadraticBezierTo(41, 108, 50, 96)
      ..quadraticBezierTo(59, 108, 68, 96)
      ..quadraticBezierTo(77, 108, 86, 96)
      ..lineTo(86, 46)
      ..cubicTo(86, 25, 70, 8, 50, 8)
      ..close();
    canvas.drawPath(body, Paint()..color = color);

    final eyes = Paint()..color = const Color(0x8C000000);
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(38, 50), width: 12, height: 16),
      eyes,
    );
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(62, 50), width: 12, height: 16),
      eyes,
    );
  }

  @override
  bool shouldRepaint(_GlyphPainter old) => old.color != color;
}
