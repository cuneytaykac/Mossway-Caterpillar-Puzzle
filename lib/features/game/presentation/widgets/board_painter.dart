import 'dart:math' as math;

import 'package:flutter/rendering.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../level/domain/cell.dart';
import '../../../level/domain/direction.dart';
import '../../../level/domain/level.dart';
import 'board_geometry.dart';

/// Oyun alanının değişmeyen katmanı (tasarım: Bot-Bolum): toprak çerçeve,
/// toprağa serpilmiş yapraklar ve tek yönlü yapraklar. Yalnızca bölüm
/// değişince yeniden çizilir.
class BoardPainter extends CustomPainter {
  BoardPainter({required this.level});

  final Level level;

  /// 2×2'lik desende yaprak açıları (derece).
  static const _leafAngles = [14.0, -20.0, -8.0, 24.0];

  @override
  void paint(Canvas canvas, Size size) {
    final g = BoardGeometry(gridSize: level.size, side: size.width);
    _paintFrame(canvas, size);
    for (var row = 0; row < level.size; row++) {
      for (var col = 0; col < level.size; col++) {
        final cell = Cell(row, col);
        final direction = level.exitDirectionOf(cell);
        if (direction != null) {
          _paintOneWay(canvas, g.centerOf(cell), g.cellSize, direction);
        } else {
          final angle = _leafAngles[(row % 2) * 2 + col % 2];
          _paintLeaf(canvas, g.centerOf(cell), g.cellSize, angle);
        }
      }
    }
  }

  void _paintFrame(Canvas canvas, Size size) {
    final k = size.width / 320;
    canvas
      ..save()
      ..scale(k);
    final outer = Path()
      ..moveTo(14, 4)
      ..lineTo(304, 4)
      ..quadraticBezierTo(317, 5, 316, 18)
      ..lineTo(316, 306)
      ..quadraticBezierTo(314, 318, 302, 317)
      ..lineTo(16, 317)
      ..quadraticBezierTo(3, 315, 4, 304)
      ..lineTo(4, 16)
      ..quadraticBezierTo(5, 4, 14, 4)
      ..close();
    canvas
      ..drawPath(outer, Paint()..color = AppColors.soil900)
      ..drawRRect(
        RRect.fromRectAndRadius(const Rect.fromLTWH(8, 8, 304, 304), const Radius.circular(16)),
        Paint()..color = AppColors.soil700,
      )
      ..restore();
  }

  /// Tasarımdaki yaprak: 40 birim uzunluk, açık üst yarı, orta ve iki yan damar.
  void _paintLeaf(Canvas canvas, Offset center, double cell, double degrees) {
    canvas
      ..save()
      ..translate(center.dx, center.dy)
      ..scale(cell / 50)
      ..rotate(degrees * math.pi / 180);
    final leaf = Path()
      ..moveTo(-20, 0)
      ..quadraticBezierTo(0, -21, 20, 0)
      ..quadraticBezierTo(0, 21, -20, 0)
      ..close();
    final light = Path()
      ..moveTo(-20, 0)
      ..quadraticBezierTo(0, -21, 20, 0)
      ..quadraticBezierTo(0, -2.8, -20, 0)
      ..close();
    final veins = Path()
      ..moveTo(-16, 0)
      ..lineTo(16, 0)
      ..moveTo(-4, 0)
      ..lineTo(-1, -9.8)
      ..moveTo(5, 0)
      ..lineTo(8, 8.4);
    canvas
      ..drawPath(leaf, Paint()..color = AppColors.leaf500)
      ..drawPath(light, Paint()..color = AppColors.leaf300.withValues(alpha: 0.55))
      ..drawPath(
        veins,
        Paint()
          ..color = AppColors.leaf700
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4
          ..strokeCap = StrokeCap.round,
      )
      ..restore();
  }

  /// Tek yönlü yaprak: koyu yaprak dairesi üstünde kâğıt rengi ok.
  void _paintOneWay(Canvas canvas, Offset center, double cell, Direction direction) {
    final radius = cell * 0.36;
    canvas.drawCircle(center, radius, Paint()..color = AppColors.leaf700);
    final angle = math.atan2(direction.dRow.toDouble(), direction.dCol.toDouble());
    canvas
      ..save()
      ..translate(center.dx, center.dy)
      ..rotate(angle);
    final arrow = Path()
      ..moveTo(-radius * 0.45, 0)
      ..lineTo(radius * 0.4, 0)
      ..moveTo(radius * 0.05, -radius * 0.38)
      ..lineTo(radius * 0.45, 0)
      ..lineTo(radius * 0.05, radius * 0.38);
    canvas
      ..drawPath(
        arrow,
        Paint()
          ..color = AppColors.paper
          ..style = PaintingStyle.stroke
          ..strokeWidth = cell * 0.07
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      )
      ..restore();
  }

  @override
  bool shouldRepaint(BoardPainter oldDelegate) => oldDelegate.level != level;
}
