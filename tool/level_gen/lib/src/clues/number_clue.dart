import '../model/puzzle.dart';
import '../solver/solution_checker.dart';
import 'clue_strategy.dart';

/// Ayrılma noktasındaki hücreye ara sayı ekler. Tek sayı ikinci çözümü
/// elemezse, ikinci çözümün o adımda gittiği hücreye de sayı ekler; bu iki
/// sayının sırası iki yolda ters olduğundan ikinci çözüm kesin elenir.
/// İşaretli (tünel ucu, kaygan, kıvrık) hücreye sayı konmaz: böğürtlen
/// işareti örter ve oyuncu kuralı göremez.
final class NumberClue implements ClueStrategy {
  const NumberClue({this.checker = const SolutionChecker()});

  final SolutionChecker checker;

  @override
  ClueKind get kind => ClueKind.number;

  @override
  Puzzle? apply(Puzzle puzzle, Divergence d) {
    if (puzzle.isMarked(d.solution[d.index])) return null;
    final first = _withNumbers(puzzle, d.solution, [d.solution[d.index]]);
    if (!checker.isValid(first, d.alternative)) return first;
    if (puzzle.isMarked(d.alternative[d.index])) return null;
    return _withNumbers(first, d.solution, [d.alternative[d.index]]);
  }

  Puzzle _withNumbers(Puzzle puzzle, List<int> solution, List<int> cells) {
    final position = {for (var i = 0; i < solution.length; i++) solution[i]: i};
    final numbers = {...puzzle.numbers, ...cells}.toList()
      ..sort((a, b) => position[a]!.compareTo(position[b]!));
    return puzzle.copyWith(numbers: numbers);
  }
}
