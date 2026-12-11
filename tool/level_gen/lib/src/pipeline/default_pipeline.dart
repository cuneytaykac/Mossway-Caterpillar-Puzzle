import '../clues/number_clue.dart';
import '../clues/shape_clue.dart';
import '../clues/wall_clue.dart';
import '../difficulty/difficulty_scorer.dart';
import '../numbers/number_placer.dart';
import '../path/path_generator.dart';
import '../solver/backtracking_solver.dart';
import '../uniqueness/uniqueness_enforcer.dart';
import 'level_pipeline.dart';

/// Varsayılan parçalarla kurulmuş üretim hattı (Composition Root).
LevelPipeline buildDefaultPipeline() {
  const solver = BacktrackingSolver();
  return LevelPipeline(
    pathGenerator: const WarnsdorffPathGenerator(),
    numberPlacer: const SpacedNumberPlacer(),
    uniquenessEnforcer: UniquenessEnforcer(
      solver: solver,
      strategies: const [
        NumberClue(),
        WallClue(),
        SlipClue(),
        CurlClue(),
      ],
    ),
    difficultyScorer: const DefaultDifficultyScorer(),
  );
}
