import 'dart:ui';

import '../../../level/domain/cell.dart';

/// Izgara ile ekran koordinatları arasındaki dönüşüm. Bütün çizim ve dokunma
/// hesapları buradan geçer; böylece tek bir yerde değişir.
final class BoardGeometry {
  /// Tasarımda oyun alanı 320 birim, ızgara kenardan 10 birim içeride.
  BoardGeometry({required this.gridSize, required this.side})
      : framePadding = side * 10 / 320,
        cellSize = side * 300 / 320 / gridSize;

  final int gridSize;
  final double side;
  final double framePadding;
  final double cellSize;

  Rect get gridRect => Rect.fromLTWH(
        framePadding,
        framePadding,
        cellSize * gridSize,
        cellSize * gridSize,
      );

  Offset centerOf(Cell cell) => Offset(
        framePadding + (cell.col + 0.5) * cellSize,
        framePadding + (cell.row + 0.5) * cellSize,
      );

  Rect rectOf(Cell cell) => Rect.fromLTWH(
        framePadding + cell.col * cellSize,
        framePadding + cell.row * cellSize,
        cellSize,
        cellSize,
      );

  /// Dokunulan noktadaki hücre; ızgara dışındaysa `null`.
  Cell? cellAt(Offset point) {
    final col = ((point.dx - framePadding) / cellSize).floor();
    final row = ((point.dy - framePadding) / cellSize).floor();
    if (row < 0 || col < 0 || row >= gridSize || col >= gridSize) return null;
    return Cell(row, col);
  }
}
