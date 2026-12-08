import 'dart:math';

import '../difficulty/difficulty_scorer.dart';
import '../model/generated_level.dart';
import '../model/grid.dart';
import '../model/puzzle.dart';
import '../numbers/number_placer.dart';
import '../pack/tier_spec.dart';
import '../path/path_generator.dart';
import '../uniqueness/uniqueness_enforcer.dart';

/// Tek bir bölüm üretir: yol → sayılar → tek çözüm → zorluk (Pipeline).
/// Her adım dışarıdan verilir; biri değişince diğerleri etkilenmez.
final class LevelPipeline {
  const LevelPipeline({
    required this.pathGenerator,
    required this.numberPlacer,
    required this.uniquenessEnforcer,
    required this.difficultyScorer,
    this.maxAttempts = 500,
  });

  final PathGenerator pathGenerator;
  final NumberPlacer numberPlacer;
  final UniquenessEnforcer uniquenessEnforcer;
  final DifficultyScorer difficultyScorer;
  final int maxAttempts;

  GeneratedLevel generate(TierSpec spec, Random random) {
    final grid = Grid(spec.size);
    for (var attempt = 0; attempt < maxAttempts; attempt++) {
      final solution = pathGenerator.generate(grid, random);
      final interior = spec.minInteriorNumbers +
          random.nextInt(spec.maxInteriorNumbers - spec.minInteriorNumbers + 1);
      final start = Puzzle(
        grid: grid,
        numbers: numberPlacer.place(solution, interior, random),
      );

      final unique = uniquenessEnforcer.enforce(
        start,
        solution,
        weights: spec.clueWeights,
        limits: spec.limits,
        random: random,
      );
      if (unique == null) continue;

      final puzzle = unique.puzzle;
      if (puzzle.walls.length < spec.minWalls) continue;
      if (puzzle.oneWay.length < spec.minOneWay) continue;

      return GeneratedLevel(
        puzzle: puzzle,
        solution: solution,
        difficulty: difficultyScorer.score(puzzle, unique.solverNodes),
      );
    }
    throw StateError(
      '"${spec.name}" için $maxAttempts denemede bölüm üretilemedi; '
      'sınırları (limits, minWalls, minOneWay) gevşetin.',
    );
  }
}
