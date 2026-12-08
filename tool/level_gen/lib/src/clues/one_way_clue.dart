import '../model/puzzle.dart';
import 'clue_strategy.dart';

/// Ayrılma hücresini tek yönlü yapar: oradan yalnızca çözümün gittiği yöne
/// çıkılabilir. Sayılı ya da zaten tek yönlü hücrelere konmaz (görsel çakışma).
final class OneWayClue implements ClueStrategy {
  const OneWayClue();

  @override
  ClueKind get kind => ClueKind.oneWay;

  @override
  Puzzle? apply(Puzzle puzzle, Divergence d) {
    final cell = d.branchCell;
    if (puzzle.numbers.contains(cell) || puzzle.oneWay.containsKey(cell)) {
      return null;
    }
    return puzzle.copyWith(oneWay: {...puzzle.oneWay, cell: d.solution[d.index]});
  }
}
