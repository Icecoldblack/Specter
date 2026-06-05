import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/tokens.dart';
import 'ghost.dart';

/// The Specter Score ring — a progress arc with the ghost living in the middle,
/// its mood (and the arc colour) shifting as the score drops below 40.
class ScoreRing extends StatelessWidget {
  const ScoreRing({
    super.key,
    required this.score,
    required this.mood,
    required this.accent,
  });

  final int score;
  final GhostMood mood;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final danger = score < 40;
    final arcColor = danger ? SpecterColors.clay : accent;
    return SizedBox(
      width: 210,
      height: 210,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Animate the arc filling in, matching the prototype's transition.
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: score / 100),
            duration: const Duration(milliseconds: 1000),
            curve: Curves.easeOut,
            builder: (context, pct, _) => CustomPaint(
              size: const Size(210, 210),
              painter: _RingPainter(pct: pct, color: arcColor),
            ),
          ),
          Ghost(
            mood: mood,
            size: 92,
            color: danger ? SpecterColors.clay : SpecterColors.forest,
          ),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({required this.pct, required this.color});

  final double pct;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    const radius = 86.0;
    final center = size.center(Offset.zero);
    final rect = Rect.fromCircle(center: center, radius: radius);

    final track = Paint()
      ..color = SpecterColors.mintWash
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14;
    canvas.drawCircle(center, radius, track);

    final arc = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, -math.pi / 2, pct * 2 * math.pi, false, arc);
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.pct != pct || old.color != color;
}
