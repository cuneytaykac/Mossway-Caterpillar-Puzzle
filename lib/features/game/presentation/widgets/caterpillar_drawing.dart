import 'dart:ui';

import '../../../../core/theme/mw_colors.dart';

/// Tahtadaki tırtıl: kareler boyunca kıvrılan tek parça gövde ve ana ekrandaki
/// tırtılın yüzü. Yalnızca son [bodyCells] kare gövdedir; gerisi yenmiş izdir.
final class CaterpillarDrawing {
  const CaterpillarDrawing();

  /// Gövdenin kaç kare uzunlukta görüneceği.
  static const bodyCells = 4;

  static const _bodyLight = Color(0xFFD4FF7A);
  static const _bodyDark = Color(0xFF4FA61C);

  /// [points]: gövde karelerinin merkezleri, kuyruktan başa.
  /// [scale]: 6×6 tahtaya göre ölçek (kare / 49,33).
  /// [jumps]: `points[i - 1] → points[i]` geçişi tünelden olan `i` değerleri;
  /// bu iki kare arasında gövde çizilmez (tırtıl kütüğün içindedir).
  void paint(Canvas canvas, List<Offset> points, double scale, {Set<int> jumps = const {}}) {
    if (points.isEmpty) return;
    final first = points.length > bodyCells ? points.length - bodyCells : 0;
    final body = points.sublist(first);
    bool jumpAfter(int i) => jumps.contains(first + i + 1);
    final ink = Paint()..color = MwColors.ink;

    // Boğumlar: kare merkezleri ve aralarındaki orta noktalar.
    final segs = <Offset>[];
    for (var i = 0; i < body.length - 1; i++) {
      segs.add(body[i]);
      if (!jumpAfter(i)) segs.add((body[i] + body[i + 1]) / 2);
    }
    final m = segs.length;
    double radiusAt(int i) => (11 + 5 * (m <= 1 ? 1 : i / (m - 1))) * scale;

    if (body.length > 1) {
      final shadow = Path()..moveTo(body.first.dx, body.first.dy);
      for (var i = 1; i < body.length; i++) {
        final p = body[i];
        if (jumpAfter(i - 1)) {
          shadow.moveTo(p.dx, p.dy);
        } else {
          shadow.lineTo(p.dx, p.dy);
        }
      }
      canvas.drawPath(
        shadow.shift(const Offset(2, 4)),
        Paint()
          ..color = const Color(0x40000000)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 34 * scale
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }
    for (var i = 0; i < m; i++) {
      canvas.drawCircle(segs[i], radiusAt(i) + 3.5 * scale, ink);
    }
    for (var i = 0; i < m; i++) {
      final c = segs[i];
      final r = radiusAt(i);
      canvas.drawCircle(
        c,
        r,
        Paint()
          ..shader = Gradient.radial(
            c + Offset(-r * 0.3, -r * 0.4),
            r * 1.6,
            const [_bodyLight, MwColors.limeDeep, _bodyDark],
            const [0, 0.55, 1],
          ),
      );
      canvas.drawOval(
        Rect.fromCenter(center: c + Offset(-r * 0.35, -r * 0.42), width: r * 0.64, height: r * 0.34),
        Paint()..color = const Color(0x8CFFFFFF),
      );
      final spot = c + Offset(r * 0.1, -r * 0.5);
      canvas
        ..drawCircle(spot, r * 0.2, Paint()..color = MwColors.sun)
        ..drawCircle(
          spot,
          r * 0.2,
          Paint()
            ..color = MwColors.ink
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.5 * scale,
        );
    }
    paintHead(canvas, body.last, scale);
  }

  /// Ana ekrandaki tırtılın yüzü; tasarımda 6×6 karede yarıçap 23,5.
  static void paintHead(Canvas canvas, Offset at, double scale) {
    final ink = Paint()..color = MwColors.ink;
    Paint stroke(double w) => Paint()
      ..color = MwColors.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = w
      ..strokeCap = StrokeCap.round;
    canvas
      ..save()
      ..translate(at.dx, at.dy)
      ..scale(scale);
    // Antenler
    canvas
      ..drawPath(
          Path()
            ..moveTo(-8, -18)
            ..cubicTo(-11, -30, -20, -34, -24, -30),
          stroke(2.6))
      ..drawPath(
          Path()
            ..moveTo(8, -18)
            ..cubicTo(10, -31, 19, -36, 24, -32),
          stroke(2.6));
    for (final o in const [Offset(-24, -30), Offset(24, -32)]) {
      canvas
        ..drawCircle(o, 3.6, Paint()..color = MwColors.sun)
        ..drawCircle(o, 3.6, stroke(2));
    }
    // Kafa
    canvas
      ..drawCircle(Offset.zero, 23.5, ink)
      ..drawCircle(Offset.zero, 20.5, Paint()..color = MwColors.lime);
    canvas
      ..save()
      ..translate(-8, -12)
      ..rotate(-0.44)
      ..drawOval(Rect.fromCenter(center: Offset.zero, width: 14, height: 7), Paint()..color = const Color(0x99FFFFFF))
      ..restore();
    // Gözler
    for (final x in const [-7.0, 8.0]) {
      final eye = Rect.fromCenter(center: Offset(x, -1), width: 13, height: 15);
      canvas
        ..drawOval(eye, Paint()..color = MwColors.white)
        ..drawOval(eye, stroke(2));
      canvas
        ..drawCircle(Offset(x + 2, 0), 4, ink)
        ..drawCircle(Offset(x + 3.4, -2), 1.6, Paint()..color = MwColors.white);
    }
    // Yanaklar ve ağız
    final blush = Paint()..color = MwColors.blush;
    canvas
      ..drawOval(Rect.fromCenter(center: const Offset(-15, 8), width: 7.6, height: 4.4), blush)
      ..drawOval(Rect.fromCenter(center: const Offset(16, 8), width: 7.6, height: 4.4), blush);
    final mouth = Path()
      ..moveTo(-5, 9)
      ..quadraticBezierTo(1, 17, 7, 9)
      ..close();
    canvas
      ..drawPath(mouth, ink)
      ..drawPath(mouth, stroke(2)..strokeJoin = StrokeJoin.round)
      ..restore();
  }
}
