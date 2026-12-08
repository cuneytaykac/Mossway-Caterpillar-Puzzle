import 'package:flutter/animation.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../level/domain/cell.dart';
import '../../../level/domain/level.dart';
import '../../../level/domain/wall.dart';
import 'board_geometry.dart';
import 'caterpillar_drawing.dart';
import '../../../../core/painting/path_effects.dart';

/// Oyun alanının değişen katmanı (tasarım: Bot-Bolum, Bot-Hata, Bot-Ipucu):
/// yenmiş toprak izi, ipucu, çitler, böğürtlenler, tırtıl ve hata halkası.
class GameLayerPainter extends CustomPainter {
  GameLayerPainter({
    required this.level,
    required this.path,
    required this.hint,
    required this.rejectMarker,
    this.eatProgress = 1,
  });

  final Level level;
  final List<Cell> path;
  final List<Cell> hint;
  final Cell? rejectMarker;

  /// Son yenen böğürtlenin küçülme animasyonu (0: tam boy, 1: kayboldu).
  final double eatProgress;

  static const _caterpillar = CaterpillarDrawing();
  static const _crumb = Color(0xFF7A644F);
  static const _errorRing = Color(0xFFA8546A);
  static const _errorTrail = Color(0xFFB86A7E);

  @override
  void paint(Canvas canvas, Size size) {
    final g = BoardGeometry(gridSize: level.size, side: size.width);
    final s = g.cellSize / 50;
    final points = [for (final c in path) g.centerOf(c)];

    _paintTrail(canvas, points, g, s);
    for (final wall in level.walls) {
      _paintFence(canvas, g, wall, s);
    }
    _paintHint(canvas, g, s);
    final eaten = path.toSet();
    for (var i = 0; i < level.numbers.length; i++) {
      final cell = level.numbers[i];
      if (!eaten.contains(cell)) _paintBerry(canvas, g.centerOf(cell), s, i + 1);
    }
    _caterpillar.paint(canvas, points, g.cellSize);
    _paintEatenBerry(canvas, g, s);
    _paintRejection(canvas, g, s);
  }

  Path _polyline(List<Offset> points) {
    final p = Path()..moveTo(points.first.dx, points.first.dy);
    for (final o in points.skip(1)) {
      p.lineTo(o.dx, o.dy);
    }
    return p;
  }

  /// Yaprak kalkar, yerinde toprak ve kırıntılar kalır.
  void _paintTrail(Canvas canvas, List<Offset> points, BoardGeometry g, double s) {
    if (points.isEmpty) return;
    final trail = _polyline(points);
    canvas.drawPath(
      trail,
      Paint()
        ..color = AppColors.soil700
        ..style = PaintingStyle.stroke
        ..strokeWidth = g.cellSize * 0.98
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    if (points.length == 1) {
      canvas.drawCircle(points.first, g.cellSize * 0.49, Paint()..color = AppColors.soil700);
    }
    final crumb = Paint()..color = _crumb.withValues(alpha: 0.5);
    for (final p in PathEffects.dotsAlong(trail.shift(Offset(6 * s, 8 * s)), 10 * s)) {
      canvas.drawCircle(p, 1.5 * s, crumb);
    }
  }

  /// Çit: iki hücre arasındaki kenarda ahşap direk, uçlarında topuz.
  void _paintFence(Canvas canvas, BoardGeometry g, Wall wall, double s) {
    final mid = (g.centerOf(wall.a) + g.centerOf(wall.b)) / 2;
    final half = 21 * s;
    final along = wall.isBetweenRows ? Offset(half, 0) : Offset(0, half);
    final start = mid - along;
    final end = mid + along;
    canvas
      ..drawLine(
        start,
        end,
        Paint()
          ..color = AppColors.wood700
          ..strokeWidth = 9 * s
          ..strokeCap = StrokeCap.round,
      )
      ..drawLine(
        start - Offset(s, s),
        end - Offset(s, s),
        Paint()
          ..color = AppColors.wood300
          ..strokeWidth = 4 * s
          ..strokeCap = StrokeCap.round,
      );
    final post = Paint()..color = AppColors.wood700;
    canvas
      ..drawCircle(start, 6 * s, post)
      ..drawCircle(end, 6 * s, post);
  }

  /// İpucu: baştan sıradaki hücrelere parlayan yol ve bal rengi noktalar.
  void _paintHint(Canvas canvas, BoardGeometry g, double s) {
    if (hint.isEmpty || path.isEmpty) return;
    final route = _polyline([g.centerOf(path.last), for (final c in hint) g.centerOf(c)]);
    canvas.drawPath(
      route,
      Paint()
        ..color = AppColors.hintGlow.withValues(alpha: 0.55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 35 * s
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    final dot = Paint()..color = AppColors.honey500;
    for (final p in PathEffects.dotsAlong(route, 14 * s)) {
      canvas.drawCircle(p, 3 * s, dot);
    }
  }

  /// Az önce yenen böğürtlen tırtılın başında küçülerek kaybolur.
  void _paintEatenBerry(Canvas canvas, BoardGeometry g, double s) {
    if (eatProgress >= 1 || path.isEmpty) return;
    final number = level.numberAt(path.last);
    if (number == null) return;
    final shrink = 1 - Curves.easeIn.transform(eatProgress);
    canvas.saveLayer(null, Paint()..color = Color.fromRGBO(0, 0, 0, shrink));
    _paintBerry(canvas, g.centerOf(path.last), s * shrink, number);
    canvas.restore();
  }

  void _paintBerry(Canvas canvas, Offset center, double s, int number) {
    canvas
      ..save()
      ..translate(center.dx, center.dy)
      ..scale(s);
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(0, 13.5), width: 25.6, height: 7.6),
      Paint()..color = const Color(0x33000000),
    );
    canvas.drawCircle(
      Offset.zero,
      15,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.24, -0.36),
          radius: 0.75,
          colors: [AppColors.berry300, Color(0xFF4A1F3A)],
        ).createShader(const Rect.fromLTWH(-15, -15, 30, 30)),
    );
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(-5.2, -6), width: 6.6, height: 4),
      Paint()..color = const Color(0x73FFFFFF),
    );
    canvas.drawPath(
      Path()
        ..moveTo(1, -15)
        ..quadraticBezierTo(4, -21, 10, -22)
        ..quadraticBezierTo(8, -16, 1, -15)
        ..close(),
      Paint()..color = AppColors.leaf700,
    );
    final text = TextPainter(
      text: TextSpan(
        text: '$number',
        style: GoogleFonts.fraunces(
          fontSize: 15.8,
          fontWeight: FontWeight.w600,
          color: AppColors.paper,
          height: 1,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    text.paint(canvas, Offset(-text.width / 2, -text.height / 2 + 0.5));
    canvas.restore();
  }

  /// Reddedilen hamle: baştan hedefe soluk pembe iz, kesik çizgili halka, ✕ rozeti.
  void _paintRejection(Canvas canvas, BoardGeometry g, double s) {
    final target = rejectMarker;
    if (target == null || path.isEmpty) return;
    final head = g.centerOf(path.last);
    final center = g.centerOf(target);
    if (path.last.isAdjacentTo(target)) {
      canvas.drawLine(
        head,
        center,
        Paint()
          ..color = _errorTrail.withValues(alpha: 0.55)
          ..strokeWidth = 25 * s
          ..strokeCap = StrokeCap.round,
      );
    }
    final ring = Path()..addOval(Rect.fromCircle(center: center, radius: 21 * s));
    canvas.drawPath(
      PathEffects.dashed(ring, 6 * s, 5 * s),
      Paint()
        ..color = _errorRing
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4 * s,
    );
    final badge = center + Offset(0, -31 * s);
    canvas.drawCircle(badge, 11 * s, Paint()..color = _errorRing);
    final cross = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..strokeWidth = 3 * s
      ..strokeCap = StrokeCap.round;
    final d = 4 * s;
    canvas
      ..drawLine(badge + Offset(-d, -d), badge + Offset(d, d), cross)
      ..drawLine(badge + Offset(d, -d), badge + Offset(-d, d), cross);
  }

  @override
  bool shouldRepaint(GameLayerPainter oldDelegate) =>
      oldDelegate.level != level ||
      oldDelegate.path != path ||
      oldDelegate.hint != hint ||
      oldDelegate.rejectMarker != rejectMarker ||
      oldDelegate.eatProgress != eatProgress;
}

