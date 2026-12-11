import '../model/puzzle.dart';
import 'clue_strategy.dart';

/// Kaygan ve kıvrık yaprakların ortak mantığı (Template Method).
///
/// Ayrılma hücresinden itibaren amaçlanan çözümün yolunu tarar ve iki yolun
/// o hücreden *farklı biçimde* geçtiği ilk hücreyi arar: biri düz geçerken
/// öbürü dönüyorsa, oraya konan işaret ikinci çözümü eler, amaçlananı korur.
/// Yolun ilk ve son hücresine, sayılı ve işaretli hücrelere konmaz.
abstract class ShapeClue implements ClueStrategy {
  const ShapeClue();

  /// `true`: amaçlanan çözüm hücreden düz geçmeli (kaygan).
  /// `false`: amaçlanan çözüm hücrede dönmeli (kıvrık).
  bool get wantsStraight;

  Puzzle mark(Puzzle puzzle, int cell);

  @override
  Puzzle? apply(Puzzle puzzle, Divergence d) {
    final grid = puzzle.grid;
    final solution = d.solution;
    final alternative = d.alternative;
    final altIndex = {
      for (var i = 0; i < alternative.length; i++) alternative[i]: i,
    };
    final from = d.index - 1 < 1 ? 1 : d.index - 1;
    for (var k = from; k < solution.length - 1; k++) {
      final cell = solution[k];
      if (puzzle.numbers.contains(cell) || puzzle.isMarked(cell)) continue;
      final j = altIndex[cell]!;
      if (j == 0 || j == alternative.length - 1) continue;
      final ours = grid.isStraight(solution[k - 1], cell, solution[k + 1]);
      final theirs = grid.isStraight(alternative[j - 1], cell, alternative[j + 1]);
      if (ours == wantsStraight && theirs != wantsStraight) {
        return mark(puzzle, cell);
      }
    }
    return null;
  }
}

/// Kaygan yaprak: tırtıl bu hücrede dönemez.
final class SlipClue extends ShapeClue {
  const SlipClue();

  @override
  ClueKind get kind => ClueKind.slip;

  @override
  bool get wantsStraight => true;

  @override
  Puzzle mark(Puzzle puzzle, int cell) =>
      puzzle.copyWith(slip: {...puzzle.slip, cell});
}

/// Kıvrık yaprak: tırtıl bu hücrede düz geçemez.
final class CurlClue extends ShapeClue {
  const CurlClue();

  @override
  ClueKind get kind => ClueKind.curl;

  @override
  bool get wantsStraight => false;

  @override
  Puzzle mark(Puzzle puzzle, int cell) =>
      puzzle.copyWith(curl: {...puzzle.curl, cell});
}
