import 'direction.dart';

/// Kare ızgaranın geometrisi. Hücreler `row * size + col` indeksiyle tutulur.
final class Grid {
  const Grid(this.size) : assert(size >= 2);

  final int size;

  int get cellCount => size * size;

  int rowOf(int cell) => cell ~/ size;

  int colOf(int cell) => cell % size;

  int indexOf(int row, int col) => row * size + col;

  bool contains(int row, int col) =>
      row >= 0 && row < size && col >= 0 && col < size;

  /// Duvarları hesaba katmadan, ızgaradaki 4 yönlü komşular.
  List<int> neighbors(int cell) {
    final row = rowOf(cell);
    final col = colOf(cell);
    return [
      for (final d in Direction.values)
        if (contains(row + d.dRow, col + d.dCol))
          indexOf(row + d.dRow, col + d.dCol),
    ];
  }

  bool areAdjacent(int a, int b) {
    final dr = (rowOf(a) - rowOf(b)).abs();
    final dc = (colOf(a) - colOf(b)).abs();
    return dr + dc == 1;
  }

  /// [from] hücresinden komşu [to] hücresine giden yön.
  Direction directionBetween(int from, int to) {
    assert(areAdjacent(from, to));
    final dr = rowOf(to) - rowOf(from);
    final dc = colOf(to) - colOf(from);
    return Direction.values.firstWhere((d) => d.dRow == dr && d.dCol == dc);
  }

  /// `a → b → c` geçişi düz mü (giriş ve çıkış aynı yönde)?
  /// Üç hücre ardışık komşu olmalıdır.
  bool isStraight(int a, int b, int c) => b - a == c - b;

  /// Hücreyi JSON için `[satır, sütun]` biçimine çevirir.
  List<int> toRowCol(int cell) => [rowOf(cell), colOf(cell)];
}
