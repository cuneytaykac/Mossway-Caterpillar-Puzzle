import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Kelebek kanat renkleri. Bahçedeki her kelebek farklı bir palet alabilir.
final class ButterflyPalette {
  const ButterflyPalette({required this.wing, required this.accent});

  final Color wing;
  final Color accent;

  /// Ana ekrandaki pembe kelebek.
  static const rose = ButterflyPalette(wing: Color(0xFFE6D3CC), accent: Color(0xFFB98C7E));

  /// Bahçe kartındaki krem kelebek.
  static const cream = ButterflyPalette(wing: Color(0xFFE9E1BE), accent: Color(0xFFC9B36A));
}

/// Doğa çizimi tarzında kelebek (tasarım: Butterfly). Koordinatlar kelebeğin
/// merkezine göre, yaklaşık -60..60 kutusunda.
final class ButterflyDrawing {
  const ButterflyDrawing(this.palette);

  final ButterflyPalette palette;

  static const _ink = Color(0xFF4A3F2C);
  static const _veinColor = Color(0xFF7A6A48);

  /// [flap]: kanat açıklığı (1 tam açık, 0'a yaklaştıkça kanatlar kapanır).
  void paint(
    Canvas canvas, {
    required Offset at,
    double scale = 1,
    double rotationDegrees = 0,
    double flap = 1,
  }) {
    canvas
      ..save()
      ..translate(at.dx, at.dy)
      ..rotate(rotationDegrees * math.pi / 180)
      ..scale(scale);
    canvas
      ..save()
      ..scale(flap, 1);
    _wings(canvas);
    canvas
      ..save()
      ..scale(-1, 1);
    _wings(canvas);
    canvas
      ..restore()
      ..restore();
    _body(canvas);
    canvas.restore();
  }

  void _wings(Canvas canvas) {
    final fill = Paint()..color = palette.wing;
    final edge = Paint()
      ..color = _ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final upper = Path()
      ..moveTo(-3, -4)
      ..cubicTo(-14, -30, -40, -44, -56, -38)
      ..cubicTo(-62, -24, -52, -4, -30, 2)
      ..cubicTo(-18, 5, -8, 3, -3, 0)
      ..close();
    canvas
      ..drawPath(upper, fill)
      ..drawPath(upper, edge);

    final band = Path()
      ..moveTo(-56, -38)
      ..cubicTo(-62, -24, -52, -4, -30, 2);
    canvas.drawPath(
      band,
      Paint()
        ..color = palette.accent.withValues(alpha: 0.9)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7,
    );

    final lower = Path()
      ..moveTo(-3, 4)
      ..cubicTo(-20, 6, -40, 16, -40, 30)
      ..cubicTo(-38, 42, -22, 44, -12, 34)
      ..cubicTo(-6, 26, -4, 16, -3, 8)
      ..close();
    canvas
      ..drawPath(lower, fill)
      ..drawPath(lower, edge);

    final veins = Path()
      ..moveTo(-4, -3)
      ..lineTo(-50, -34)
      ..moveTo(-5, -1)
      ..lineTo(-48, -16)
      ..moveTo(-6, 1)
      ..lineTo(-36, -2)
      ..moveTo(-4, 6)
      ..lineTo(-34, 26)
      ..moveTo(-4, 8)
      ..lineTo(-20, 38);
    canvas.drawPath(
      veins,
      Paint()
        ..color = _veinColor.withValues(alpha: 0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1,
    );

    canvas
      ..drawCircle(const Offset(-40, -22), 4, Paint()..color = _ink.withValues(alpha: 0.75))
      ..drawCircle(const Offset(-26, 28), 5, Paint()..color = palette.accent)
      ..drawCircle(const Offset(-26, 28), 2.2, Paint()..color = _ink);
  }

  void _body(Canvas canvas) {
    final ink = Paint()..color = _ink;
    final body = Path()
      ..moveTo(0, -18)
      ..cubicTo(4, -18, 5, -8, 4, 8)
      ..cubicTo(3, 28, -3, 28, -4, 8)
      ..cubicTo(-5, -8, -4, -18, 0, -18)
      ..close();
    canvas
      ..drawPath(body, ink)
      ..drawCircle(const Offset(0, -22), 5, ink);
    final antennae = Path()
      ..moveTo(-2, -26)
      ..cubicTo(-6, -38, -11, -42, -14, -44)
      ..moveTo(2, -26)
      ..cubicTo(6, -38, 11, -42, 14, -44);
    canvas
      ..drawPath(
        antennae,
        Paint()
          ..color = _ink
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.8
          ..strokeCap = StrokeCap.round,
      )
      ..drawCircle(const Offset(-14, -44), 2, ink)
      ..drawCircle(const Offset(14, -44), 2, ink);
  }
}

/// Küçük kelebek simgesi (bahçe kartı).
class ButterflyIcon extends StatelessWidget {
  const ButterflyIcon({super.key, this.size = 46, this.palette = ButterflyPalette.cream});

  final double size;
  final ButterflyPalette palette;

  @override
  Widget build(BuildContext context) => SizedBox.square(
        dimension: size,
        child: CustomPaint(painter: _ButterflyIconPainter(palette)),
      );
}

class _ButterflyIconPainter extends CustomPainter {
  const _ButterflyIconPainter(this.palette);

  final ButterflyPalette palette;

  @override
  void paint(Canvas canvas, Size size) {
    // Tasarımdaki viewBox: -60..60 (120 birim), içinde 0.9 ölçek.
    final unit = size.width / 120;
    ButterflyDrawing(palette).paint(canvas, at: size.center(Offset.zero), scale: 0.9 * unit);
  }

  @override
  bool shouldRepaint(_ButterflyIconPainter oldDelegate) => oldDelegate.palette != palette;
}
