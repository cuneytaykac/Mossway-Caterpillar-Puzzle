import 'dart:math';

import '../model/puzzle.dart';

/// Bir bölümün zorluk puanını hesaplar (Strategy: formül değiştirilebilir).
abstract interface class DifficultyScorer {
  double score(Puzzle puzzle, int solverNodes);
}

/// Puan = çözücünün emeği (log ölçek) + sayı başına düşen hücre + ek kurallar.
/// Çözücünün çok dal denemesi, oyuncunun da çok düşünmesi demektir.
final class DefaultDifficultyScorer implements DifficultyScorer {
  const DefaultDifficultyScorer();

  @override
  double score(Puzzle puzzle, int solverNodes) {
    final effort = log(solverNodes + 1) / ln10 * 10;
    final sparsity = puzzle.grid.cellCount / puzzle.numbers.length * 2;
    final extras = puzzle.walls.length * 0.5 +
        puzzle.tunnels.length ~/ 2 * 1.5 +
        (puzzle.slip.length + puzzle.curl.length) * 1.0;
    return ((effort + sparsity + extras) * 10).round() / 10;
  }
}
