import 'dart:math' as math;

import 'package:flutter/animation.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/painting/path_effects.dart';
import '../../../../core/theme/mw_colors.dart';
import '../../../level/domain/cell.dart';
import '../../../level/domain/level.dart';
import '../../../level/domain/wall.dart';
import 'board_geometry.dart';
import 'board_painter.dart';
import 'caterpillar_drawing.dart';
import 'leaf_shapes.dart';

/// Oyun alanının değişen katmanı: yenmiş kareler, çitler, böğürtlenler,
/// ipucu, tırtıl ve hata işareti.
class GameLayerPainter extends CustomPainter {
  GameLayerPainter({
    required this.level,
    required this.path,
    required this.hint,
    required this.rejectMarker,
    this.eatProgress = 1,
    this.pulse = 0,
  });

  final Level level;
  final List<Cell> path;
  final List<Cell> hint;
  final Cell? rejectMarker;

  /// Son yenen böğürtlenin küçülme animasyonu (0: tam boy, 1: kayboldu).
  final double eatProgress;

  /// Sıradaki böğürtlenin ve ipucunun yanıp sönmesi (0–1, döngüsel).
  final double pulse;

  static const _caterpillar = CaterpillarDrawing();

  @override
  void paint(Canvas canvas, Size size) {
    final g = BoardGeometry(gridSize: level.size, side: size.width);
    final k = g.scale;
    final trailEnd = path.length - CaterpillarDrawing.bodyCells;
    for (var i = 0; i < path.length; i++) {
      final cell = path[i];
      BoardPainter.paintTile(canvas, g, cell, eaten: true);
      if (i < trailEnd) {
        LeafShapes.paintStub(canvas, g.centerOf(cell), g.cellSize * 0.82, LeafShapes.angleOf(cell.row, cell.col));
      }
    }
    for (final wall in level.walls) {
      _paintFence(canvas, g, wall);
    }
    final eaten = path.toSet();
    final next = _nextBerry(eaten);
    for (var i = 0; i < level.numbers.length; i++) {
      final cell = level.numbers[i];
      if (!eaten.contains(cell)) _paintBerry(canvas, g.centerOf(cell), g.cellSize * 0.8, k, i + 1, cell == next);
    }
    _paintHint(canvas, g);
    _caterpillar.paint(
      canvas,
      [for (final c in path) g.centerOf(c)],
      k,
      jumps: {
        for (var i = 1; i < path.length; i++)
          if (level.isTunnelJump(path[i - 1], path[i])) i,
      },
    );
    for (final cell in path) {
      // Tünel ağızları tırtılın üstünde kalır: tırtıl kütüğün içinden geçer.
      final tunnel = level.tunnelIndexOf(cell);
      if (tunnel != null) {
        BoardPainter.paintTunnelEnd(canvas, g.centerOf(cell), g.cellSize * 0.4, tunnel);
        continue;
      }
      final c = g.centerOf(cell) + Offset(g.cellSize * 0.32, -g.cellSize * 0.32);
      BoardPainter.paintMarkBadge(canvas, level, cell, c, math.max(9.0, g.cellSize * 0.2));
    }
    _paintEatenBerry(canvas, g);
    _paintRejection(canvas, g);
  }

  Cell? _nextBerry(Set<Cell> eaten) {
    for (final c in level.numbers) {
      if (!eaten.contains(c)) return c;
    }
    return null;
  }

  /// Çit: iki kare arasındaki boşlukta ahşap çubuk, uçlarında direk.
  void _paintFence(Canvas canvas, BoardGeometry g, Wall wall) {
    final ra = g.rectOf(wall.a);
    final rb = g.rectOf(wall.b);
    final Rect bar;
    final Offset p1, p2;
    if (wall.isBetweenRows) {
      final y = (ra.center.dy + rb.center.dy) / 2;
      bar = Rect.fromLTRB(ra.left - 3, y - 4, ra.right + 3, y + 4);
      p1 = Offset(ra.left - 2, y);
      p2 = Offset(ra.right + 2, y);
    } else {
      final x = (ra.center.dx + rb.center.dx) / 2;
      bar = Rect.fromLTRB(x - 4, ra.top - 3, x + 4, ra.bottom + 3);
      p1 = Offset(x, ra.top - 2);
      p2 = Offset(x, ra.bottom + 2);
    }
    final outline = Paint()
      ..color = MwColors.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;
    final rr = RRect.fromRectAndRadius(bar, const Radius.circular(4));
    canvas
      ..drawRRect(rr, Paint()..color = MwColors.fence)
      ..drawRRect(rr, outline);
    for (final p in [p1, p2]) {
      canvas
        ..drawCircle(p, 5, Paint()..color = MwColors.fencePost)
        ..drawCircle(p, 5, outline);
    }
  }

  void _paintBerry(Canvas canvas, Offset center, double diameter, double k, int number, bool isNext,
      {double opacity = 1}) {
    final r = diameter / 2;
    if (isNext) {
      final t = Curves.easeOut.transform(pulse);
      canvas.drawCircle(
        center,
        r * (0.9 + 0.6 * t),
        Paint()
          ..color = MwColors.sun.withValues(alpha: 0.9 * (1 - t))
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3,
      );
    }
    final circle = Path()..addOval(Rect.fromCircle(center: center, radius: r));
    canvas
      ..save()
      ..clipPath(circle)
      ..drawCircle(center, r, Paint()..color = MwColors.berryDeep.withValues(alpha: opacity))
      ..drawCircle(center + Offset(-r * 0.12, -r * 0.15), r * 0.92, Paint()..color = MwColors.berry.withValues(alpha: opacity))
      ..restore();
    canvas.drawCircle(
      center,
      r - 1.5,
      Paint()
        ..color = MwColors.ink.withValues(alpha: opacity)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
    // Sapındaki küçük yaprak
    final ck = math.min(1.4, math.max(0.7, k));
    final cap = RRect.fromRectAndCorners(
      Rect.fromLTWH(center.dx, center.dy - r - 4, 12 * ck, 8 * ck),
      topRight: const Radius.circular(8),
      bottomLeft: const Radius.circular(8),
    );
    canvas
      ..drawRRect(cap, Paint()..color = const Color(0xFF5FB548).withValues(alpha: opacity))
      ..drawRRect(
        cap,
        Paint()
          ..color = MwColors.ink.withValues(alpha: opacity)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
    final text = TextPainter(
      text: TextSpan(
        text: '$number',
        style: GoogleFonts.lilitaOne(fontSize: diameter * 0.5, color: MwColors.white.withValues(alpha: opacity), height: 1),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    text.paint(canvas, center - Offset(text.width / 2, text.height / 2));
  }

  /// İpucu: baştan sıradaki karelere sarı kesik yol, parlayan halkalar ve
  /// 1-2-3 rozetleri.
  void _paintHint(Canvas canvas, BoardGeometry g) {
    if (hint.isEmpty || path.isEmpty) return;
    final k = g.scale;
    final route = Path()..moveTo(g.centerOf(path.last).dx, g.centerOf(path.last).dy);
    for (final c in hint) {
      route.lineTo(g.centerOf(c).dx, g.centerOf(c).dy);
    }
    final dot = Paint()..color = MwColors.sun;
    for (final p in PathEffects.dotsAlong(route, 16 * k)) {
      canvas.drawCircle(p, 5 * k, dot);
    }
    final glow = 0.35 + 0.45 * (1 - (2 * pulse - 1).abs());
    for (var i = 0; i < hint.length; i++) {
      final c = g.centerOf(hint[i]);
      canvas.drawCircle(
        c,
        g.cellSize * 0.46,
        Paint()
          ..color = MwColors.sun.withValues(alpha: glow)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4,
      );
      final b = c + Offset(g.cellSize * 0.3, -g.cellSize * 0.3);
      canvas
        ..drawCircle(b, 9, dot)
        ..drawCircle(
          b,
          9,
          Paint()
            ..color = MwColors.ink
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
      final t = TextPainter(
        text: TextSpan(
          text: '${i + 1}',
          style: GoogleFonts.rubik(fontSize: 11, fontWeight: FontWeight.w800, color: MwColors.ink, height: 1),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      t.paint(canvas, b - Offset(t.width / 2, t.height / 2));
    }
  }

  /// Az önce yenen böğürtlen tırtılın başında küçülerek kaybolur.
  void _paintEatenBerry(Canvas canvas, BoardGeometry g) {
    if (eatProgress >= 1 || path.isEmpty) return;
    final number = level.numberAt(path.last);
    if (number == null) return;
    final shrink = 1 - Curves.easeIn.transform(eatProgress);
    _paintBerry(canvas, g.centerOf(path.last), g.cellSize * 0.8 * shrink, g.scale * shrink, number, false,
        opacity: shrink);
  }

  /// Reddedilen kare: kırmızı kesik çerçeve ve "!" rozeti.
  void _paintRejection(Canvas canvas, BoardGeometry g) {
    final target = rejectMarker;
    if (target == null) return;
    final k = g.scale;
    final rect = g.rectOf(target).inflate(2);
    final rr = RRect.fromRectAndRadius(rect, Radius.circular(14 * k));
    canvas.drawRRect(rr, Paint()..color = MwColors.error.withValues(alpha: 0.25));
    canvas.drawPath(
      PathEffects.dashed(Path()..addRRect(rr), 7, 5),
      Paint()
        ..color = MwColors.errorRing
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4,
    );
    final b = Offset(rect.right - 4, rect.top + 4);
    canvas
      ..drawCircle(b, 11, Paint()..color = MwColors.error)
      ..drawCircle(
        b,
        11,
        Paint()
          ..color = MwColors.ink
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5,
      );
    final bang = Paint()
      ..color = MwColors.white
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas
      ..drawLine(b + const Offset(0, -5), b + const Offset(0, 1.5), bang)
      ..drawLine(b + const Offset(0, 5.5), b + const Offset(0, 5.6), bang);
  }

  @override
  bool shouldRepaint(GameLayerPainter oldDelegate) =>
      oldDelegate.level != level ||
      oldDelegate.path != path ||
      oldDelegate.hint != hint ||
      oldDelegate.rejectMarker != rejectMarker ||
      oldDelegate.eatProgress != eatProgress ||
      oldDelegate.pulse != pulse;
}
