import 'package:flutter/rendering.dart';

import '../../../../core/theme/mw_colors.dart';
import '../../../level/domain/cell.dart';
import '../../../level/domain/level.dart';
import 'board_geometry.dart';
import 'leaf_shapes.dart';

/// Oyun alanının değişmeyen katmanı: ahşap tahta, yosunlu kareler, yapraklar
/// kütük tünelleri, kaygan ve kıvrık yaprakların rozetleri. Yalnızca bölüm değişince yeniden çizilir.
class BoardPainter extends CustomPainter {
  BoardPainter({required this.level});

  final Level level;

  @override
  void paint(Canvas canvas, Size size) {
    final g = BoardGeometry(gridSize: level.size, side: size.width);
    _paintFrame(canvas, size);
    final berries = level.numbers.toSet();
    for (var row = 0; row < level.size; row++) {
      for (var col = 0; col < level.size; col++) {
        final cell = Cell(row, col);
        paintTile(canvas, g, cell);
        if (berries.contains(cell)) continue;
        final tunnel = level.tunnelIndexOf(cell);
        if (tunnel != null) {
          paintTunnelEnd(canvas, g.centerOf(cell), g.cellSize * 0.4, tunnel);
          continue;
        }
        LeafShapes.paintLeaf(canvas, g.centerOf(cell), g.cellSize * 0.82, LeafShapes.variantOf(row, col),
            LeafShapes.angleOf(row, col));
        paintMarkBadge(canvas, level, cell, g.centerOf(cell), 15 * g.scale);
      }
    }
  }

  void _paintFrame(Canvas canvas, Size size) {
    final k = size.width / 358;
    final outer = RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(28 * k));
    canvas
      ..drawRRect(outer, Paint()..color = MwColors.boardWood)
      ..drawRRect(
        outer.deflate(4 * k + 1.5 * k),
        Paint()
          ..color = MwColors.boardRim
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3 * k,
      )
      ..drawRRect(
        outer.deflate(2 * k),
        Paint()
          ..color = MwColors.ink
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4 * k,
      );
  }

  /// Yosunlu kare: üstte açık, altta koyu ince kenar.
  static void paintTile(Canvas canvas, BoardGeometry g, Cell cell, {bool eaten = false}) {
    final rect = g.rectOf(cell);
    final rr = RRect.fromRectAndRadius(rect, Radius.circular(12 * g.scale));
    canvas
      ..save()
      ..clipRRect(rr)
      ..drawRect(rect, Paint()..color = eaten ? MwColors.tileEaten : MwColors.tile)
      ..drawRect(Rect.fromLTWH(rect.left, rect.top, rect.width, 2 * g.scale),
          Paint()..color = eaten ? MwColors.tileEatenTop : MwColors.tileTop);
    if (!eaten) {
      canvas.drawRect(Rect.fromLTWH(rect.left, rect.bottom - 3 * g.scale, rect.width, 3 * g.scale),
          Paint()..color = MwColors.tileBottom);
    }
    canvas.restore();
  }

  /// Hücrenin işareti varsa rozetini çizer (kaygan ya da kıvrık).
  static void paintMarkBadge(Canvas canvas, Level level, Cell cell, Offset center, double radius) {
    if (level.isSlip(cell)) {
      paintSlipBadge(canvas, center, radius);
    } else if (level.isCurl(cell)) {
      paintCurlBadge(canvas, center, radius);
    }
  }

  static void _paintBadgeDisc(Canvas canvas, Offset center, double radius) {
    canvas
      ..drawCircle(center, radius, Paint()..color = MwColors.sunLight)
      ..drawCircle(
        center,
        radius,
        Paint()
          ..color = MwColors.ink
          ..style = PaintingStyle.stroke
          ..strokeWidth = radius * 0.2,
      );
  }

  /// Krem daire içinde su damlası (kaygan yaprak: dönülmez).
  static void paintSlipBadge(Canvas canvas, Offset center, double radius) {
    _paintBadgeDisc(canvas, center, radius);
    final drop = Path()
      ..moveTo(0, -7)
      ..cubicTo(4, -2, 6, 1, 6, 3)
      ..arcToPoint(const Offset(-6, 3), radius: const Radius.circular(6))
      ..cubicTo(-6, 1, -4, -2, 0, -7)
      ..close();
    final shine = Path()
      ..moveTo(-2, 2)
      ..arcToPoint(const Offset(0, 5), radius: const Radius.circular(2.5), clockwise: false);
    canvas
      ..save()
      ..translate(center.dx, center.dy + radius * 0.06)
      ..scale(radius / 10)
      ..drawPath(drop, Paint()..color = MwColors.dew)
      ..drawPath(
        drop,
        Paint()
          ..color = MwColors.ink
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6,
      )
      ..drawPath(
        shine,
        Paint()
          ..color = const Color(0xFFFFFFFF)
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeWidth = 1.4,
      )
      ..restore();
  }

  /// Krem daire içinde kıvrık ok (kıvrık yaprak: düz geçilmez).
  static void paintCurlBadge(Canvas canvas, Offset center, double radius) {
    _paintBadgeDisc(canvas, center, radius);
    final stroke = Paint()
      ..color = MwColors.berryDeep
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = 2.6;
    final curl = Path()
      ..moveTo(-5, 5)
      ..lineTo(-5, -1)
      ..arcToPoint(const Offset(3, -1), radius: const Radius.circular(4))
      ..lineTo(3, 2);
    final head = Path()
      ..moveTo(0, 0)
      ..lineTo(3, 4)
      ..lineTo(6, 0);
    canvas
      ..save()
      ..translate(center.dx - radius * 0.05, center.dy)
      ..scale(radius / 10)
      ..drawPath(curl, stroke)
      ..drawPath(head, stroke)
      ..restore();
  }

  /// Kütük tünelinin ağzı: çift rengi halka, kabuk, kesit ve karanlık delik.
  /// [pair]: tünelin sırası; aynı renkli iki ağız birbirine bağlıdır.
  static void paintTunnelEnd(Canvas canvas, Offset center, double radius, int pair) {
    final pairColor = MwColors.tunnelPairs[pair % MwColors.tunnelPairs.length];
    final outline = Paint()
      ..color = MwColors.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = radius * 0.12;
    canvas
      ..drawCircle(center, radius * 1.16, Paint()..color = pairColor)
      ..drawCircle(center, radius * 1.16, outline)
      ..drawCircle(center, radius, Paint()..color = MwColors.bark)
      ..drawCircle(center, radius * 0.74, Paint()..color = MwColors.logWood)
      ..drawCircle(
        center,
        radius * 0.58,
        Paint()
          ..color = MwColors.logRing
          ..style = PaintingStyle.stroke
          ..strokeWidth = radius * 0.07,
      )
      ..drawCircle(center, radius * 0.42, Paint()..color = MwColors.ink)
      ..drawCircle(center, radius, outline);
  }

  @override
  bool shouldRepaint(BoardPainter oldDelegate) => oldDelegate.level != level;
}
