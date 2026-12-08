import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Oyun ekranının toprak zemini (tasarım: Bot-Bolum): benekler ve ot
/// filizleri. 390×844 tasarımından ekran boyutuna ölçeklenir.
class SoilBackground extends StatelessWidget {
  const SoilBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.soil700,
      child: Stack(
        children: [
          const Positioned.fill(child: CustomPaint(painter: _SoilPainter())),
          Positioned.fill(child: child),
        ],
      ),
    );
  }
}

class _SoilPainter extends CustomPainter {
  const _SoilPainter();

  static const List<({double x, double y, double rx, double ry, Color color})> _specks = [
    (x: 355.0, y: 358.0, rx: 3.9, ry: 3.0, color: Color(0xFF6B5642)),
    (x: 304.0, y: 508.0, rx: 5.2, ry: 4.0, color: Color(0xFF76614C)),
    (x: 296.0, y: 816.0, rx: 2.6, ry: 2.0, color: Color(0xFF6B5642)),
    (x: 233.0, y: 70.0, rx: 2.6, ry: 2.0, color: Color(0xFF54412F)),
    (x: 47.0, y: 276.0, rx: 2.6, ry: 2.0, color: Color(0xFF76614C)),
    (x: 242.0, y: 713.0, rx: 3.25, ry: 2.5, color: Color(0xFF6B5642)),
    (x: 340.0, y: 66.0, rx: 2.6, ry: 2.0, color: Color(0xFF54412F)),
    (x: 31.0, y: 748.0, rx: 5.2, ry: 4.0, color: Color(0xFF6B5642)),
    (x: 359.0, y: 317.0, rx: 3.25, ry: 2.5, color: Color(0xFF6B5642)),
    (x: 331.0, y: 591.0, rx: 5.2, ry: 4.0, color: Color(0xFF6B5642)),
    (x: 348.0, y: 841.0, rx: 2.6, ry: 2.0, color: Color(0xFF6B5642)),
    (x: 228.0, y: 291.0, rx: 2.6, ry: 2.0, color: Color(0xFF76614C)),
    (x: 366.0, y: 395.0, rx: 5.2, ry: 4.0, color: Color(0xFF6B5642)),
    (x: 342.0, y: 355.0, rx: 3.25, ry: 2.5, color: Color(0xFF6B5642)),
    (x: 11.0, y: 472.0, rx: 3.25, ry: 2.5, color: Color(0xFF54412F)),
    (x: 181.0, y: 172.0, rx: 5.2, ry: 4.0, color: Color(0xFF6B5642)),
    (x: 312.0, y: 119.0, rx: 2.6, ry: 2.0, color: Color(0xFF76614C)),
    (x: 252.0, y: 60.0, rx: 3.9, ry: 3.0, color: Color(0xFF76614C)),
    (x: 111.0, y: 786.0, rx: 3.25, ry: 2.5, color: Color(0xFF6B5642)),
    (x: 147.0, y: 132.0, rx: 3.25, ry: 2.5, color: Color(0xFF54412F)),
    (x: 378.0, y: 253.0, rx: 2.6, ry: 2.0, color: Color(0xFF76614C)),
    (x: 203.0, y: 400.0, rx: 2.6, ry: 2.0, color: Color(0xFF76614C)),
    (x: 254.0, y: 82.0, rx: 2.6, ry: 2.0, color: Color(0xFF76614C)),
    (x: 85.0, y: 459.0, rx: 3.25, ry: 2.5, color: Color(0xFF54412F)),
    (x: 205.0, y: 562.0, rx: 5.2, ry: 4.0, color: Color(0xFF54412F)),
    (x: 142.0, y: 140.0, rx: 5.2, ry: 4.0, color: Color(0xFF76614C)),
    (x: 220.0, y: 563.0, rx: 5.2, ry: 4.0, color: Color(0xFF54412F)),
    (x: 142.0, y: 723.0, rx: 3.9, ry: 3.0, color: Color(0xFF6B5642)),
    (x: 212.0, y: 367.0, rx: 3.25, ry: 2.5, color: Color(0xFF76614C)),
    (x: 349.0, y: 389.0, rx: 3.25, ry: 2.5, color: Color(0xFF6B5642)),
    (x: 118.0, y: 154.0, rx: 3.9, ry: 3.0, color: Color(0xFF76614C)),
    (x: 42.0, y: 180.0, rx: 5.2, ry: 4.0, color: Color(0xFF54412F)),
    (x: 77.0, y: 237.0, rx: 5.2, ry: 4.0, color: Color(0xFF54412F)),
    (x: 337.0, y: 238.0, rx: 2.6, ry: 2.0, color: Color(0xFF6B5642)),
    (x: 6.0, y: 496.0, rx: 5.2, ry: 4.0, color: Color(0xFF6B5642)),
    (x: 301.0, y: 186.0, rx: 3.9, ry: 3.0, color: Color(0xFF6B5642)),
    (x: 134.0, y: 288.0, rx: 5.2, ry: 4.0, color: Color(0xFF54412F)),
    (x: 2.0, y: 149.0, rx: 2.6, ry: 2.0, color: Color(0xFF76614C)),
    (x: 214.0, y: 547.0, rx: 2.6, ry: 2.0, color: Color(0xFF76614C)),
    (x: 189.0, y: 624.0, rx: 3.9, ry: 3.0, color: Color(0xFF54412F)),
  ];

  static const List<({double x, double y, double scale, double angle})> _sprigs = [
    (x: 28.0, y: 130.0, scale: 1.1, angle: -10.0),
    (x: 360.0, y: 220.0, scale: 0.9, angle: 12.0),
    (x: 22.0, y: 540.0, scale: 1.0, angle: -6.0),
    (x: 366.0, y: 610.0, scale: 1.1, angle: 8.0),
    (x: 56.0, y: 800.0, scale: 0.9, angle: -12.0),
    (x: 334.0, y: 806.0, scale: 1.0, angle: 10.0),
  ];

  static const _sprigColor = Color(0xFF7E8F62);

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..save()
      ..scale(size.width / 390, size.height / 844);
    for (final s in _specks) {
      canvas.drawOval(
        Rect.fromCenter(center: Offset(s.x, s.y), width: s.rx * 2, height: s.ry * 2),
        Paint()..color = s.color,
      );
    }
    final stem = Paint()
      ..color = _sprigColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    final leaf = Paint()..color = _sprigColor;
    for (final s in _sprigs) {
      canvas
        ..save()
        ..translate(s.x, s.y)
        ..scale(s.scale)
        ..rotate(s.angle * math.pi / 180)
        ..drawLine(Offset.zero, const Offset(0, -30), stem)
        ..drawPath(
          Path()
            ..moveTo(0, -10)
            ..cubicTo(-8, -12, -12, -18, -12, -22)
            ..cubicTo(-6, -20, -2, -16, 0, -10)
            ..close()
            ..moveTo(0, -18)
            ..cubicTo(8, -20, 12, -26, 12, -30)
            ..cubicTo(6, -28, 2, -24, 0, -18)
            ..close(),
          leaf,
        )
        ..restore();
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_SoilPainter oldDelegate) => false;
}
