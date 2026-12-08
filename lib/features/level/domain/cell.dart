import 'direction.dart';

/// Izgaradaki bir hücre. Değer nesnesidir: aynı satır ve sütun, aynı hücredir.
final class Cell {
  const Cell(this.row, this.col);

  final int row;
  final int col;

  bool isAdjacentTo(Cell other) =>
      (row - other.row).abs() + (col - other.col).abs() == 1;

  Cell step(Direction direction) =>
      Cell(row + direction.dRow, col + direction.dCol);

  /// Komşu bir hücreye giden yön; komşu değilse `null`.
  Direction? directionTo(Cell other) {
    for (final d in Direction.values) {
      if (row + d.dRow == other.row && col + d.dCol == other.col) return d;
    }
    return null;
  }

  @override
  bool operator ==(Object other) =>
      other is Cell && other.row == row && other.col == col;

  @override
  int get hashCode => Object.hash(row, col);

  @override
  String toString() => '($row,$col)';
}
