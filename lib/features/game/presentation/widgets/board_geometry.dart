import 'dart:ui';

import '../../../level/domain/cell.dart';

/// Izgara ile ekran koordinatları arasındaki dönüşüm. Bütün çizim ve dokunma
/// hesapları buradan geçer.
///
/// Tasarımda tahta 358 birim genişlikte: 4 birim kontur + 12 birim iç boşluk,
/// kareler arasında 6×6 ve üstünde 6, daha küçüklerde 8 birim aralık.
final class BoardGeometry {
  BoardGeometry({required this.gridSize, required this.side})
      : framePadding = side * 16 / 358,
        gap = side * (gridSize >= 6 ? 6 : 8) / 358 {
    cellSize = (side - 2 * framePadding - gap * (gridSize - 1)) / gridSize;
  }

  final int gridSize;
  final double side;

  /// Dış kenardan ilk kareye uzaklık.
  final double framePadding;

  /// Kareler arası boşluk.
  final double gap;

  late final double cellSize;

  /// Tasarımda 6×6 tahtanın karesi 49,33 birim; çizimler buna göre ölçeklenir.
  double get scale => cellSize / 49.33;

  double get _step => cellSize + gap;

  Rect get gridRect => Rect.fromLTWH(framePadding, framePadding, side - 2 * framePadding, side - 2 * framePadding);

  Offset centerOf(Cell cell) => Offset(
        framePadding + cell.col * _step + cellSize / 2,
        framePadding + cell.row * _step + cellSize / 2,
      );

  Rect rectOf(Cell cell) => Rect.fromLTWH(
        framePadding + cell.col * _step,
        framePadding + cell.row * _step,
        cellSize,
        cellSize,
      );

  /// Dokunulan noktadaki hücre (aralıklar en yakın kareye sayılır); ızgara
  /// dışındaysa `null`.
  Cell? cellAt(Offset point) {
    final col = ((point.dx - framePadding + gap / 2) / _step).floor();
    final row = ((point.dy - framePadding + gap / 2) / _step).floor();
    if (row < 0 || col < 0 || row >= gridSize || col >= gridSize) return null;
    return Cell(row, col);
  }
}
