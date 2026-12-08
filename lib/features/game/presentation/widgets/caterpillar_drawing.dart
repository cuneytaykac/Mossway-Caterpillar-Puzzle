import 'package:flutter/rendering.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/painting/path_effects.dart';

/// Tırtılı verilen noktalar boyunca çizer (tasarım: Bot-Bolum, Caterpillar).
/// Bütün ölçüler 50 birimlik hücreye göredir ve hücre boyuna ölçeklenir.
final class CaterpillarDrawing {
  const CaterpillarDrawing();

  static const _seam = Color(0xFF6E8746);
  static const _faceInk = Color(0xFF3A4128);

  /// [points]: kuyruktan başa hücre merkezleri. [cell]: hücre kenarı.
  void paint(Canvas canvas, List<Offset> points, double cell) {
    if (points.isEmpty) return;
    final s = cell / 50;
    if (points.length > 1) {
      final body = _smoothPath(points, cell * 0.42);
      _stroke(canvas, body.shift(Offset(1.5 * s, 4 * s)), 29.4 * s,
          const Color(0xFF000000).withValues(alpha: 0.16));
      _stroke(canvas, body, 31 * s, AppColors.caterpillarLine);
      _stroke(canvas, body, 28.4 * s, AppColors.caterpillarBody);
      final side = AppColors.caterpillarSide.withValues(alpha: 0.75);
      _stroke(canvas, PathEffects.offsetCurve(body, 9.6 * s), 6.5 * s, side);
      _stroke(canvas, PathEffects.offsetCurve(body, -9.6 * s), 6.5 * s, side);
      _stroke(canvas, body, 8.5 * s, AppColors.caterpillarLight.withValues(alpha: 0.8));
      _stroke(canvas, body, 1.1 * s, _seam.withValues(alpha: 0.7), roundCap: false);
    }
    _paintHead(canvas, points, s);
  }

  void _stroke(Canvas canvas, Path path, double width, Color color, {bool roundCap = true}) {
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..strokeCap = roundCap ? StrokeCap.round : StrokeCap.butt
        ..strokeJoin = StrokeJoin.round,
    );
  }

  /// Köşeleri [radius] ile yumuşatılmış yol; düz devam eden noktalar atlanır.
  Path _smoothPath(List<Offset> points, double radius) {
    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (var i = 1; i < points.length - 1; i++) {
      final inDir = _unit(points[i] - points[i - 1]);
      final outDir = _unit(points[i + 1] - points[i]);
      if ((inDir - outDir).distance < 0.001) continue;
      final a = points[i] - inDir * radius;
      final b = points[i] + outDir * radius;
      path
        ..lineTo(a.dx, a.dy)
        ..quadraticBezierTo(points[i].dx, points[i].dy, b.dx, b.dy);
    }
    path.lineTo(points.last.dx, points.last.dy);
    return path;
  }

  Offset _unit(Offset v) => v.distance == 0 ? Offset.zero : v / v.distance;

  void _paintHead(Canvas canvas, List<Offset> points, double s) {
    final heading = points.length > 1
        ? _unit(points.last - points[points.length - 2])
        : const Offset(0, 1);
    // Baş dönmez; gözler ve ağız gidiş yönüne 2 birim kayar.
    final look = heading * 2;

    canvas
      ..save()
      ..translate(points.last.dx, points.last.dy)
      ..scale(s);

    canvas.drawOval(
      Rect.fromCenter(center: const Offset(2, 4), width: 34, height: 30),
      Paint()..color = const Color(0xFF000000).withValues(alpha: 0.14),
    );
    canvas.drawPath(
      Path()
        ..moveTo(-6, -15)
        ..cubicTo(-8, -21, -11, -24, -13, -26)
        ..moveTo(6, -15)
        ..cubicTo(8, -21, 11, -24, 13, -26),
      Paint()
        ..color = _seam
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(
      Offset.zero,
      17,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.24, -0.4),
          radius: 0.8,
          colors: [AppColors.caterpillarHeadLight, AppColors.caterpillarHeadDark],
        ).createShader(const Rect.fromLTWH(-17, -17, 34, 34)),
    );
    canvas.drawCircle(
      Offset.zero,
      17,
      Paint()
        ..color = AppColors.caterpillarLine
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3,
    );
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(-5, -8), width: 14, height: 7),
      Paint()..color = const Color(0xFFFFFFFF).withValues(alpha: 0.3),
    );

    final eye = Paint()..color = _faceInk;
    final glint = Paint()..color = const Color(0xFFFFFFFF);
    for (final x in const [-5.5, 5.5]) {
      final c = Offset(x, 0) + look;
      canvas
        ..drawOval(Rect.fromCenter(center: c, width: 4.8, height: 5.6), eye)
        ..drawCircle(c + const Offset(0.7, -0.9), 0.8, glint);
    }
    final smile = Offset(0, 0) + look;
    canvas.drawPath(
      Path()
        ..moveTo(smile.dx - 2.6, smile.dy + 6.5)
        ..quadraticBezierTo(smile.dx, smile.dy + 8.5, smile.dx + 2.6, smile.dy + 6.5),
      Paint()
        ..color = _faceInk
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..strokeCap = StrokeCap.round,
    );
    canvas.restore();
  }
}
