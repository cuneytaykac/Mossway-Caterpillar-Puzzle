import '../../level/domain/cell.dart';

/// Parmak hızlı gidip hücre atladığında, baştan hedefe giden komşu hücreleri
/// sırayla üretir. Önce farkın büyük olduğu eksende ilerler.
final class DragRoute {
  const DragRoute();

  List<Cell> between(Cell from, Cell to) {
    final route = <Cell>[];
    var row = from.row;
    var col = from.col;
    while (row != to.row || col != to.col) {
      final dr = to.row - row;
      final dc = to.col - col;
      if (dr.abs() >= dc.abs()) {
        row += dr.sign;
      } else {
        col += dc.sign;
      }
      route.add(Cell(row, col));
    }
    return route;
  }
}
