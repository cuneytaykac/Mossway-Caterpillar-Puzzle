import 'dart:math' as math;
import 'dart:ui';

/// Tahtadaki yaprak çizimleri (tasarım: üç yaprak biçimi, yenmiş sap).
/// Hepsi 40×40 birimlik kutuda, merkez (20, 20).
abstract final class LeafShapes {
  static const _fillTop = Color(0xFF78C455);
  static const _fillBottom = Color(0xFF3C8B3B);
  static const _outline = Color(0xFF1E4A22);
  static const _vein = Color(0xFF2A6B2C);
  static const _shine = Color(0xFFC9F2A0);
  static const _shadow = Color(0x590F2A17);

  static Path _oval() => Path()
    ..moveTo(20, 3)
    ..cubicTo(32, 10, 34, 25, 20, 35)
    ..cubicTo(6, 25, 8, 10, 20, 3)
    ..close();

  static Path _heart() => Path()
    ..moveTo(20, 35)
    ..cubicTo(6, 27, 3, 14, 11, 8)
    ..cubicTo(15, 5, 18, 6, 20, 10)
    ..cubicTo(22, 6, 25, 5, 29, 8)
    ..cubicTo(37, 14, 34, 27, 20, 35)
    ..close();

  static Path _long() => Path()
    ..moveTo(20, 2)
    ..cubicTo(30, 11, 30, 26, 20, 35)
    ..cubicTo(10, 26, 10, 11, 20, 2)
    ..close();

  /// Yan damarlar: (orta damardaki y, yatay açılım, dikey yükseliş).
  static const _veins = [
    [(13.0, 6.0, 4.0), (20.0, 8.0, 4.0), (27.0, 6.0, 3.0)],
    [(17.0, 8.0, 5.0), (24.0, 9.0, 3.0)],
    [(12.0, 4.0, 3.0), (19.0, 5.0, 3.0), (26.0, 4.0, 3.0)],
  ];
  static const _midTop = [6.0, 11.0, 5.0];

  /// Hücreye göre biçim (0–2) ve açı; tasarımdaki dağılımla aynı.
  static int variantOf(int row, int col) => (row * 5 + col * 3) % 3;
  static double angleOf(int row, int col) => ((row * 47 + col * 83) % 360) * math.pi / 180;

  /// [center] etrafında [size] genişliğinde yaprak çizer.
  static void paintLeaf(Canvas canvas, Offset center, double size, int variant, double angle) {
    final shape = switch (variant) { 0 => _oval(), 1 => _heart(), _ => _long() };
    canvas
      ..save()
      ..translate(center.dx, center.dy)
      ..rotate(angle)
      ..scale(size / 40)
      ..translate(-20, -20);
    canvas.drawPath(shape.shift(const Offset(2, 3)), Paint()..color = _shadow);
    canvas.drawLine(const Offset(20, 34), const Offset(20, 39), _stroke(_outline, 2.2));
    canvas.drawPath(
      shape,
      Paint()
        ..shader = Gradient.linear(const Offset(0, 0), const Offset(40, 40), const [_fillTop, _fillBottom]),
    );
    canvas.drawPath(shape, _stroke(_outline, 1.8)..strokeJoin = StrokeJoin.round);
    canvas.drawLine(Offset(20, _midTop[variant]), const Offset(20, 33), _stroke(_vein, 1.6));
    final vein = _stroke(_vein, 1.1);
    for (final (y, dx, dy) in _veins[variant]) {
      canvas
        ..drawLine(Offset(20, y), Offset(20 + dx, y - dy), vein)
        ..drawLine(Offset(20, y), Offset(20 - dx, y - dy), vein);
    }
    canvas.drawPath(
      Path()
        ..moveTo(15, 12)
        ..quadraticBezierTo(17, 9, 20, 8),
      _stroke(_shine.withValues(alpha: 0.8), 1.4),
    );
    canvas.restore();
  }

  /// Yenmiş yaprak: kısa sap, ısırılmış dip ve kırıntılar.
  static void paintStub(Canvas canvas, Offset center, double size, double angle) {
    canvas
      ..save()
      ..translate(center.dx, center.dy)
      ..rotate(angle)
      ..scale(size / 40)
      ..translate(-20, -20);
    canvas.drawLine(const Offset(20, 30), const Offset(20, 37), _stroke(const Color(0xFF3C2A14), 2.4));
    final bitten = Path()
      ..moveTo(13, 30)
      ..cubicTo(12, 25, 15, 22, 17, 24)
      ..cubicTo(18, 21, 22, 21, 23, 24)
      ..cubicTo(25, 22, 28, 25, 27, 30)
      ..close();
    canvas
      ..drawPath(bitten, Paint()..color = const Color(0xFF5E8C3A))
      ..drawPath(bitten, _stroke(const Color(0xFF3C2A14), 1.6)..strokeJoin = StrokeJoin.round);
    final crumb = Paint()..color = const Color(0xFF6FA048);
    canvas
      ..drawCircle(const Offset(9, 16), 1.8, crumb)
      ..drawCircle(const Offset(30, 13), 1.4, crumb)
      ..drawCircle(const Offset(27, 19), 1.2, crumb)
      ..drawCircle(const Offset(12, 9), 1.2, crumb);
    canvas.restore();
  }

  static Paint _stroke(Color color, double width) => Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeWidth = width
    ..strokeCap = StrokeCap.round;
}
