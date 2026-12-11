import '../model/puzzle.dart';

/// Bir yolun bulmacanın bütün kurallarına uyup uymadığını denetler.
final class SolutionChecker {
  const SolutionChecker();

  bool isValid(Puzzle puzzle, List<int> path) {
    final cellCount = puzzle.grid.cellCount;
    if (path.length != cellCount) return false;
    if (path.toSet().length != cellCount) return false;
    if (path.first != puzzle.start || path.last != puzzle.end) return false;

    final order = {for (var i = 0; i < puzzle.numbers.length; i++) puzzle.numbers[i]: i};
    var nextNumber = 0;
    for (var i = 0; i < path.length; i++) {
      final cell = path[i];
      if (i > 0) {
        final previous = path[i - 1];
        final jump = puzzle.tunnels[previous] == cell;
        if (!jump && !puzzle.grid.areAdjacent(previous, cell)) return false;
        if (!jump && puzzle.isWalled(previous, cell)) return false;
        // Tünele komşudan girildiyse sıradaki hücre öbür uç olmalı.
        final other = puzzle.tunnels[previous];
        if (other != null && !jump && (i < 2 || path[i - 2] != other)) return false;
      }
      if (puzzle.tunnels.containsKey(cell) && (i == 0 || i == path.length - 1)) return false;
      if (puzzle.slip.contains(cell) || puzzle.curl.contains(cell)) {
        if (i == 0 || i == path.length - 1) return false;
        final straight = puzzle.grid.isStraight(path[i - 1], cell, path[i + 1]);
        if (puzzle.slip.contains(cell) && !straight) return false;
        if (puzzle.curl.contains(cell) && straight) return false;
      }
      final rank = order[cell];
      if (rank != null) {
        if (rank != nextNumber) return false;
        nextNumber++;
      }
    }
    return nextNumber == puzzle.numbers.length;
  }
}
