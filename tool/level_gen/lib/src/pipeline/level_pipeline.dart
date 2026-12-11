import 'dart:math';

import '../difficulty/difficulty_scorer.dart';
import '../model/generated_level.dart';
import '../model/grid.dart';
import '../model/puzzle.dart';
import '../numbers/number_placer.dart';
import '../pack/tier_spec.dart';
import '../path/path_generator.dart';
import '../path/tunnel_digger.dart';
import '../uniqueness/uniqueness_enforcer.dart';

/// Tek bir bölüm üretir: yol → tüneller → sayılar → tek çözüm → zorluk (Pipeline).
/// Her adım dışarıdan verilir; biri değişince diğerleri etkilenmez.
final class LevelPipeline {
  const LevelPipeline({
    required this.pathGenerator,
    required this.numberPlacer,
    required this.uniquenessEnforcer,
    required this.difficultyScorer,
    this.tunnelDigger = const TunnelDigger(),
    this.maxAttempts = 500,
  });

  final PathGenerator pathGenerator;
  final NumberPlacer numberPlacer;
  final UniquenessEnforcer uniquenessEnforcer;
  final DifficultyScorer difficultyScorer;
  final TunnelDigger tunnelDigger;
  final int maxAttempts;

  GeneratedLevel generate(TierSpec spec, Random random) {
    final grid = Grid(spec.size);
    for (var attempt = 0; attempt < maxAttempts; attempt++) {
      var solution = pathGenerator.generate(grid, random);
      var tunnels = const <int, int>{};
      if (spec.tunnels > 0) {
        final dug = tunnelDigger.dig(grid, solution, spec.tunnels, random);
        if (dug == null) continue;
        solution = dug.path;
        tunnels = dug.tunnels;
      }
      final interior = spec.minInteriorNumbers +
          random.nextInt(spec.maxInteriorNumbers - spec.minInteriorNumbers + 1);
      final numbers = numberPlacer.place(solution, interior, random);
      // Böğürtlen tünel ağzını örtmesin.
      if (numbers.any(tunnels.containsKey)) continue;
      final start = Puzzle(grid: grid, numbers: numbers, tunnels: tunnels);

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
      if (puzzle.slip.length < spec.minSlip) continue;
      if (puzzle.curl.length < spec.minCurl) continue;

      return GeneratedLevel(
        puzzle: puzzle,
        solution: solution,
        difficulty: difficultyScorer.score(puzzle, unique.solverNodes),
      );
    }
    throw StateError(
      '"${spec.name}" için $maxAttempts denemede bölüm üretilemedi; '
      'sınırları (limits, minWalls, minSlip, minCurl, tunnels) gevşetin.',
    );
  }
}
