import 'package:flutter/material.dart';

import '../theme/tokens.dart';

/// The geometric line icons from the prototype's `Icon` component, drawn in a
/// 24×24 space. Kept as hand-built paths so they match the brand exactly
/// (especially the skull and flame), rather than leaning on Material glyphs.
enum SpecterIconName {
  home,
  feed,
  invest,
  streak,
  bolt,
  check,
  lock,
  arrowR,
  x,
  bell,
  eye,
  card,
  skull,
  sliders,
}

class AppIcon extends StatelessWidget {
  const AppIcon(
    this.name, {
    super.key,
    this.size = 24,
    this.color = SpecterColors.ink,
    this.strokeWidth = 2,
  });

  final SpecterIconName name;
  final double size;
  final Color color;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _IconPainter(name, color, strokeWidth),
      ),
    );
  }
}

class _IconPainter extends CustomPainter {
  _IconPainter(this.name, this.color, this.strokeWidth);

  final SpecterIconName name;
  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 24);

    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final fill = Paint()..color = color;

    switch (name) {
      case SpecterIconName.home:
        canvas.drawPath(
          Path()
            ..moveTo(4, 11.5)
            ..lineTo(12, 4)
            ..lineTo(20, 11.5),
          stroke,
        );
        canvas.drawPath(
          Path()
            ..moveTo(6, 10.5)
            ..lineTo(6, 20)
            ..lineTo(18, 20)
            ..lineTo(18, 10.5),
          stroke,
        );

      case SpecterIconName.feed:
        _line(canvas, stroke, 5, 7, 19, 7);
        _line(canvas, stroke, 5, 12, 19, 12);
        _line(canvas, stroke, 5, 17, 14, 17);

      case SpecterIconName.invest:
        canvas.drawPath(
          Path()
            ..moveTo(4, 16)
            ..lineTo(9, 11)
            ..lineTo(12.5, 14.5)
            ..lineTo(20, 7),
          stroke,
        );
        canvas.drawPath(
          Path()
            ..moveTo(15, 7)
            ..lineTo(20, 7)
            ..lineTo(20, 12),
          stroke,
        );

      case SpecterIconName.streak:
        canvas.drawPath(
          Path()
            ..moveTo(12, 3)
            ..cubicTo(13.5, 6, 10.5, 7.5, 10.5, 10)
            ..arcToPoint(const Offset(16.5, 12),
                radius: const Radius.circular(4.5), clockwise: false)
            ..cubicTo(16.9, 15, 14.7, 17.5, 12, 17.5)
            ..arcToPoint(const Offset(7, 12),
                radius: const Radius.circular(5), clockwise: true)
            ..cubicTo(7, 10.8, 7.4, 10, 7.9, 9.4)
            ..cubicTo(8.2, 10.4, 9, 11, 9, 11)
            ..cubicTo(9, 8, 9.5, 5.5, 12, 3),
          stroke,
        );

      case SpecterIconName.bolt:
        canvas.drawPath(
          Path()
            ..moveTo(13, 3)
            ..lineTo(5, 13)
            ..lineTo(10, 13)
            ..lineTo(9, 21)
            ..lineTo(17, 10)
            ..lineTo(12, 10)
            ..lineTo(13, 3)
            ..close(),
          fill,
        );

      case SpecterIconName.check:
        canvas.drawPath(
          Path()
            ..moveTo(5, 12.5)
            ..lineTo(10, 17)
            ..lineTo(19, 7),
          stroke,
        );

      case SpecterIconName.lock:
        canvas.drawRRect(
          RRect.fromLTRBR(5, 10, 19, 20, const Radius.circular(2.5)),
          stroke,
        );
        canvas.drawPath(
          Path()
            ..moveTo(8, 10)
            ..lineTo(8, 7.5)
            ..arcToPoint(const Offset(16, 7.5),
                radius: const Radius.circular(4), clockwise: true)
            ..lineTo(16, 10),
          stroke,
        );

      case SpecterIconName.arrowR:
        canvas.drawPath(
          Path()
            ..moveTo(5, 12)
            ..lineTo(18, 12)
            ..moveTo(13, 7)
            ..lineTo(18, 12)
            ..lineTo(13, 17),
          stroke,
        );

      case SpecterIconName.x:
        _line(canvas, stroke, 6, 6, 18, 18);
        _line(canvas, stroke, 18, 6, 6, 18);

      case SpecterIconName.bell:
        canvas.drawPath(
          Path()
            ..moveTo(6, 16)
            ..lineTo(6, 11)
            ..arcToPoint(const Offset(18, 11),
                radius: const Radius.circular(6),
                largeArc: true,
                clockwise: true)
            ..lineTo(18, 16)
            ..lineTo(19.5, 18.5)
            ..lineTo(4.5, 18.5)
            ..lineTo(6, 16)
            ..close(),
          stroke,
        );
        canvas.drawPath(
          Path()
            ..moveTo(10, 20)
            ..arcToPoint(const Offset(14, 20),
                radius: const Radius.circular(2), clockwise: false),
          stroke,
        );

      case SpecterIconName.eye:
        canvas.drawPath(
          Path()
            ..moveTo(2.5, 12)
            ..cubicTo(2.5, 12, 6, 5.5, 12, 5.5)
            ..cubicTo(18, 5.5, 21.5, 12, 21.5, 12)
            ..cubicTo(21.5, 12, 18, 18.5, 12, 18.5)
            ..cubicTo(6, 18.5, 2.5, 12, 2.5, 12)
            ..close(),
          stroke,
        );
        canvas.drawCircle(const Offset(12, 12), 3, stroke);

      case SpecterIconName.card:
        canvas.drawRRect(
          RRect.fromLTRBR(3, 6, 21, 18, const Radius.circular(2.5)),
          stroke,
        );
        _line(canvas, stroke, 3, 10, 21, 10);

      case SpecterIconName.skull:
        canvas.drawPath(
          Path()
            ..moveTo(12, 3)
            ..arcToPoint(const Offset(7, 17),
                radius: const Radius.circular(8), clockwise: false)
            ..lineTo(7, 19.5)
            ..arcToPoint(const Offset(8.5, 21),
                radius: const Radius.circular(1.5), clockwise: false)
            ..lineTo(15.5, 21)
            ..arcToPoint(const Offset(17, 19.5),
                radius: const Radius.circular(1.5), clockwise: false)
            ..lineTo(17, 17)
            ..arcToPoint(const Offset(12, 3),
                radius: const Radius.circular(8), clockwise: false)
            ..close(),
          stroke,
        );
        canvas.drawCircle(const Offset(9, 11), 1.6, fill);
        canvas.drawCircle(const Offset(15, 11), 1.6, fill);

      case SpecterIconName.sliders:
        _line(canvas, stroke, 4, 7, 20, 7);
        _line(canvas, stroke, 4, 12, 20, 12);
        _line(canvas, stroke, 4, 17, 20, 17);
        final knob = Paint()..color = color;
        final ring = Paint()
          ..color = const Color(0xFFFBFAF3)
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth;
        for (final p in const [Offset(9, 7), Offset(15, 12), Offset(11, 17)]) {
          canvas.drawCircle(p, 2.4, knob);
          canvas.drawCircle(p, 2.4, ring);
        }
    }
  }

  void _line(Canvas canvas, Paint paint, double x1, double y1, double x2,
      double y2) {
    canvas.drawLine(Offset(x1, y1), Offset(x2, y2), paint);
  }

  @override
  bool shouldRepaint(_IconPainter old) =>
      old.name != name ||
      old.color != color ||
      old.strokeWidth != strokeWidth;
}
