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
        if (!puzzle.grid.areAdjacent(previous, cell)) return false;
        if (puzzle.isWalled(previous, cell)) return false;
        final forced = puzzle.oneWay[previous];
        if (forced != null && forced != cell) return false;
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
