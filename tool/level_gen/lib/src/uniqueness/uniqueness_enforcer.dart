import 'dart:math';

import '../clues/clue_strategy.dart';
import '../model/puzzle.dart';
import '../solver/solver.dart';

/// Bir bölümde izin verilen en fazla ipucu sayıları.
final class ClueLimits {
  const ClueLimits({
    required this.maxNumbers,
    this.maxWalls = 0,
    this.maxSlip = 0,
    this.maxCurl = 0,
  });

  final int maxNumbers;
  final int maxWalls;
  final int maxSlip;
  final int maxCurl;

  bool allows(Puzzle puzzle) =>
      puzzle.numbers.length <= maxNumbers &&
      puzzle.walls.length <= maxWalls &&
      puzzle.slip.length <= maxSlip &&
      puzzle.curl.length <= maxCurl;
}

final class UniqueResult {
  const UniqueResult({required this.puzzle, required this.solverNodes});

  final Puzzle puzzle;

  /// Son (tek çözümlü) aramanın düğüm sayısı.
  final int solverNodes;
}

/// Çözücü ikinci bir çözüm buldukça, ağırlıklarına göre seçilen bir ipucu
/// stratejisiyle onu eler; tek çözüm kalana kadar tekrarlar.
final class UniquenessEnforcer {
  UniquenessEnforcer({
    required this.solver,
    required List<ClueStrategy> strategies,
    this.maxIterations = 40,
  }) : _strategies = {for (final s in strategies) s.kind: s};

  final Solver solver;
  final Map<ClueKind, ClueStrategy> _strategies;
  final int maxIterations;

  /// Tek çözüm sağlanamazsa ya da [limits] aşılırsa `null` döner.
  UniqueResult? enforce(
    Puzzle puzzle,
    List<int> solution, {
    required Map<ClueKind, int> weights,
    required ClueLimits limits,
    required Random random,
  }) {
    var current = puzzle;
    for (var i = 0; i < maxIterations; i++) {
      final result = solver.solve(current, limit: 2);
      if (result.isUnique) {
        return UniqueResult(puzzle: current, solverNodes: result.nodes);
      }
      if (!result.hasSolution) {
        throw StateError('Amaçlanan çözüm kayboldu; bir ipucu stratejisi hatalı.');
      }

      final alternative = result.solutions.firstWhere(
        (s) => !_samePath(s, solution),
      );
      final divergence = Divergence.between(solution, alternative);
      final next = _applyClue(current, divergence, weights, random);
      if (next == null || !limits.allows(next)) return null;
      current = next;
    }
    return null;
  }

  Puzzle? _applyClue(
    Puzzle puzzle,
    Divergence divergence,
    Map<ClueKind, int> weights,
    Random random,
  ) {
    for (var attempt = 0; attempt < 4; attempt++) {
      final kind = _pickWeighted(weights, random);
      final strategy = _strategies[kind];
      final next = strategy?.apply(puzzle, divergence);
      if (next != null) return next;
    }
    return _strategies[ClueKind.number]?.apply(puzzle, divergence);
  }

  ClueKind _pickWeighted(Map<ClueKind, int> weights, Random random) {
    final total = weights.values.fold<int>(0, (sum, w) => sum + w);
    var roll = random.nextInt(total);
    for (final entry in weights.entries) {
      roll -= entry.value;
      if (roll < 0) return entry.key;
    }
    return weights.keys.last;
  }

  static bool _samePath(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}
