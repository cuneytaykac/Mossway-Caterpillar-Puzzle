import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../../theme/mw_colors.dart';

/// Ana ekrandaki ve açılış ekranındaki detaylı yeşil tırtıl. Tasarımdaki
/// 160×110 birimlik çizim [width] genişliğe ölçeklenir.
class HeroCaterpillar extends StatelessWidget {
  const HeroCaterpillar({super.key, this.width = 150});

  final double width;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
        child: CustomPaint(size: Size(width, width * 110 / 160), painter: const HeroCaterpillarPainter()),
      );
}

class HeroCaterpillarPainter extends CustomPainter {
  const HeroCaterpillarPainter();

  static const _segs = [(20.0, 86.0, 11.0), (36.0, 80.0, 13.5), (54.0, 72.0, 16.0), (73.0, 66.0, 17.5), (92.0, 64.0, 18.0)];
  static const _hx = 124.0, _hy = 46.0;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 160);
    const ink = MwColors.ink;
    Paint stroke(double w) => Paint()
      ..color = ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = w
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawOval(Rect.fromCenter(center: const Offset(80, 103), width: 132, height: 10),
        Paint()..color = const Color(0x33000000));

    // Ayaklar
    for (final (x, y, r) in _segs) {
      final foot = Path()
        ..moveTo(x - 5, y + r - 4)
        ..quadraticBezierTo(x, y + r + 9, x + 5, y + r - 4);
      canvas
        ..drawPath(foot, Paint()..color = const Color(0xFF4FA61C))
        ..drawPath(foot, stroke(2.5));
    }
    // Boğumlar
    for (final (x, y, r) in _segs) {
      final c = Offset(x, y);
      canvas
        ..drawCircle(
          c,
          r,
          Paint()
            ..shader = ui.Gradient.radial(Offset(x - r * 0.3, y - r * 0.4), r * 1.5,
                const [Color(0xFFD4FF7A), Color(0xFF8BE22E), Color(0xFF4FA61C)], const [0, 0.55, 1]),
        )
        ..drawCircle(c, r, stroke(3.5));
    }
    for (final (x, y, r) in _segs) {
      _ellipse(canvas, Offset(x - r * 0.35, y - r * 0.4), r * 0.3, r * 0.16, -25, const Color(0x99FFFFFF));
    }
    for (final (x, y, r) in _segs.skip(1)) {
      final c = Offset(x + r * 0.1, y - r * 0.5);
      canvas
        ..drawCircle(c, r * 0.2, Paint()..color = MwColors.sun)
        ..drawCircle(c, r * 0.2, stroke(1.8));
    }
    // Antenler
    canvas
      ..drawPath(
          Path()
            ..moveTo(_hx - 12, _hy - 22)
            ..cubicTo(_hx - 16, _hy - 40, _hx - 28, _hy - 46, _hx - 34, _hy - 40)
            ..cubicTo(_hx - 38, _hy - 34, _hx - 30, _hy - 30, _hx - 26, _hy - 36),
          stroke(3))
      ..drawPath(
          Path()
            ..moveTo(_hx + 12, _hy - 22)
            ..cubicTo(_hx + 14, _hy - 42, _hx + 28, _hy - 48, _hx + 34, _hy - 42)
            ..cubicTo(_hx + 38, _hy - 36, _hx + 30, _hy - 32, _hx + 26, _hy - 38),
          stroke(3));
    // Kafa
    const h = Offset(_hx, _hy);
    canvas
      ..drawCircle(
        h,
        27,
        Paint()
          ..shader = ui.Gradient.radial(const Offset(_hx - 8, _hy - 12), 40,
              const [Color(0xFFE2FF96), Color(0xFF9BEA3A), Color(0xFF58B020)], const [0, 0.5, 1]),
      )
      ..drawCircle(h, 27, stroke(3.5));
    _ellipse(canvas, const Offset(_hx - 11, _hy - 16), 9, 4.5, -25, const Color(0xA6FFFFFF));
    for (final dx in const [-10.0, 10.0]) {
      final eye = Rect.fromCenter(center: Offset(_hx + dx, _hy - 1), width: 17, height: 20);
      canvas
        ..drawOval(eye, Paint()..color = MwColors.white)
        ..drawOval(eye, stroke(2.5))
        ..drawCircle(Offset(_hx + dx + 2, _hy + 1), 5.5, Paint()..color = ink)
        ..drawCircle(Offset(_hx + dx + 4, _hy - 2), 2.2, Paint()..color = MwColors.white)
        ..drawCircle(Offset(_hx + dx, _hy + 4), 1, Paint()..color = MwColors.white);
    }
    canvas
      ..drawPath(
          Path()
            ..moveTo(_hx - 17, _hy - 15)
            ..relativeQuadraticBezierTo(6, -4, 11, -1),
          stroke(2.4))
      ..drawPath(
          Path()
            ..moveTo(_hx + 6, _hy - 16)
            ..relativeQuadraticBezierTo(6, -3, 11, 1),
          stroke(2.4));
    final blush = Paint()..color = const Color(0xE6FF8FB0);
    canvas
      ..drawOval(Rect.fromCenter(center: const Offset(_hx - 19, _hy + 11), width: 10, height: 6), blush)
      ..drawOval(Rect.fromCenter(center: const Offset(_hx + 19, _hy + 11), width: 10, height: 6), blush);
    final mouth = Path()
      ..moveTo(_hx - 7, _hy + 11)
      ..quadraticBezierTo(_hx, _hy + 21, _hx + 7, _hy + 11)
      ..close();
    canvas
      ..drawPath(mouth, Paint()..color = ink)
      ..drawPath(mouth, stroke(2.4))
      ..drawPath(
          Path()
            ..moveTo(_hx - 3, _hy + 15.5)
            ..quadraticBezierTo(_hx, _hy + 18, _hx + 3, _hy + 15.5)
            ..close(),
          Paint()..color = const Color(0xFFFF6E9A));
    for (final o in const [Offset(_hx - 26, _hy - 36), Offset(_hx + 26, _hy - 38)]) {
      canvas
        ..drawCircle(o, 4.5, Paint()..color = MwColors.sun)
        ..drawCircle(o, 4.5, stroke(2.5));
    }
  }

  void _ellipse(Canvas canvas, Offset c, double rx, double ry, double deg, Color color) {
    canvas
      ..save()
      ..translate(c.dx, c.dy)
      ..rotate(deg * 3.1415926 / 180)
      ..drawOval(Rect.fromCenter(center: Offset.zero, width: rx * 2, height: ry * 2), Paint()..color = color)
      ..restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
