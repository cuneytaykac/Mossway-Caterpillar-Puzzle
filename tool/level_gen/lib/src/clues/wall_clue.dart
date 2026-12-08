import '../model/puzzle.dart';
import '../model/wall.dart';
import 'clue_strategy.dart';

/// İkinci çözümün ayrılırken kullandığı geçide çit koyar. Bu geçit amaçlanan
/// çözümde hiç kullanılmaz: ayrılma hücresinin çözümdeki iki komşusu
/// `solution[index - 2]` ve `solution[index]`'tir, ikisi de `alternative[index]` değildir.
final class WallClue implements ClueStrategy {
  const WallClue();

  @override
  ClueKind get kind => ClueKind.wall;

  @override
  Puzzle? apply(Puzzle puzzle, Divergence d) {
    final wall = Wall(d.branchCell, d.alternative[d.index]);
    if (puzzle.walls.contains(wall)) return null;
    return puzzle.copyWith(walls: {...puzzle.walls, wall});
  }
}
