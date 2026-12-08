import 'dart:math' as math;

import 'package:flutter/rendering.dart';

import '../../../../core/theme/mw_colors.dart';
import '../../../level/domain/cell.dart';
import '../../../level/domain/direction.dart';
import '../../../level/domain/level.dart';
import 'board_geometry.dart';
import 'leaf_shapes.dart';

/// Oyun alanının değişmeyen katmanı: ahşap tahta, yosunlu kareler, yapraklar
/// ve tek yönlü yaprakların okları. Yalnızca bölüm değişince yeniden çizilir.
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
        LeafShapes.paintLeaf(canvas, g.centerOf(cell), g.cellSize * 0.82, LeafShapes.variantOf(row, col),
            LeafShapes.angleOf(row, col));
        final direction = level.exitDirectionOf(cell);
        if (direction != null) paintArrowBadge(canvas, g.centerOf(cell), 15 * g.scale, direction);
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

  /// Krem daire içinde mürekkep ok (tek yönlü yaprak).
  static void paintArrowBadge(Canvas canvas, Offset center, double radius, Direction direction) {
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
    final s = radius / 15;
    final arrow = Path()
      ..moveTo(0, -9)
      ..lineTo(8, 1)
      ..lineTo(3, 1)
      ..lineTo(3, 9)
      ..lineTo(-3, 9)
      ..lineTo(-3, 1)
      ..lineTo(-8, 1)
      ..close();
    canvas
      ..save()
      ..translate(center.dx, center.dy)
      ..rotate(math.atan2(direction.dCol.toDouble(), -direction.dRow.toDouble()))
      ..scale(s)
      ..drawPath(arrow, Paint()..color = MwColors.ink)
      ..restore();
  }

  @override
  bool shouldRepaint(BoardPainter oldDelegate) => oldDelegate.level != level;
}
