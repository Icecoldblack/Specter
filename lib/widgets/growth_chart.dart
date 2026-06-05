import 'package:flutter/material.dart';

import '../theme/tokens.dart';

/// The portfolio growth chart — a rising line with the usual wobble and a soft
/// gradient fill beneath it. Ported from the prototype's `GrowthChart`.
class GrowthChart extends StatelessWidget {
  const GrowthChart({super.key, this.color = SpecterColors.forest});

  final Color color;

  static const _points = <double>[
    820, 1010, 980, 1320, 1560, 1490, 1880, 2240, 2390, 2980, 3460, 4182,
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 130,
      width: double.infinity,
      child: CustomPaint(painter: _ChartPainter(_points, color)),
    );
  }
}

class _ChartPainter extends CustomPainter {
  _ChartPainter(this.points, this.color);

  final List<double> points;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    const pad = 6.0;
    final min = points.reduce((a, b) => a < b ? a : b) * 0.9;
    final max = points.reduce((a, b) => a > b ? a : b) * 1.04;

    double dx(int i) => pad + (i / (points.length - 1)) * (size.width - pad * 2);
    double dy(double v) =>
        size.height - pad - ((v - min) / (max - min)) * (size.height - pad * 2);

    final line = Path()..moveTo(dx(0), dy(points[0]));
    for (var i = 1; i < points.length; i++) {
      line.lineTo(dx(i), dy(points[i]));
    }

    final area = Path.from(line)
      ..lineTo(dx(points.length - 1), size.height)
      ..lineTo(dx(0), size.height)
      ..close();

    canvas.drawPath(
      area,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [color.withValues(alpha: 0.28), color.withValues(alpha: 0)],
        ).createShader(Offset.zero & size),
    );

    canvas.drawPath(
      line,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    final last = Offset(dx(points.length - 1), dy(points.last));
    canvas.drawCircle(last, 4.5, Paint()..color = color);
    canvas.drawCircle(
      last,
      4.5,
      Paint()
        ..color = SpecterColors.paper
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );
  }

  @override
  bool shouldRepaint(_ChartPainter old) => old.color != color;
}
