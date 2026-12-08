import '../clues/clue_strategy.dart';
import '../uniqueness/uniqueness_enforcer.dart';
import 'tier_spec.dart';

/// Paket 1: 50 bölüm.
/// 1–3 öğretici (4×4), 4–10 (5×5), 11–20 (6×6), 21–30 çitli (6×6),
/// 31–40 çitli (7×7), 41–50 tek yönlü yapraklar (6×6).
const List<TierSpec> pack01 = [
  TierSpec(
    name: '01-03 öğretici 4x4',
    count: 3,
    size: 4,
    minInteriorNumbers: 1,
    maxInteriorNumbers: 1,
    clueWeights: {ClueKind.number: 1},
    limits: ClueLimits(maxNumbers: 5),
    candidatesPerLevel: 5,
    pickEasiest: true,
  ),
  TierSpec(
    name: '04-10 temel 5x5',
    count: 7,
    size: 5,
    minInteriorNumbers: 1,
    maxInteriorNumbers: 2,
    clueWeights: {ClueKind.number: 1},
    limits: ClueLimits(maxNumbers: 7),
  ),
  TierSpec(
    name: '11-20 temel 6x6',
    count: 10,
    size: 6,
    minInteriorNumbers: 2,
    maxInteriorNumbers: 3,
    clueWeights: {ClueKind.number: 1},
    limits: ClueLimits(maxNumbers: 10),
  ),
  TierSpec(
    name: '21-30 çitli 6x6',
    count: 10,
    size: 6,
    minInteriorNumbers: 1,
    maxInteriorNumbers: 2,
    clueWeights: {ClueKind.number: 1, ClueKind.wall: 3},
    limits: ClueLimits(maxNumbers: 7, maxWalls: 6),
    minWalls: 2,
  ),
  TierSpec(
    name: '31-40 çitli 7x7',
    count: 10,
    size: 7,
    minInteriorNumbers: 2,
    maxInteriorNumbers: 3,
    clueWeights: {ClueKind.number: 1, ClueKind.wall: 3},
    limits: ClueLimits(maxNumbers: 9, maxWalls: 8),
    minWalls: 2,
  ),
  TierSpec(
    name: '41-50 tek yönlü 6x6',
    count: 10,
    size: 6,
    minInteriorNumbers: 1,
    maxInteriorNumbers: 2,
    clueWeights: {ClueKind.number: 1, ClueKind.wall: 1, ClueKind.oneWay: 3},
    limits: ClueLimits(maxNumbers: 7, maxWalls: 4, maxOneWay: 5),
    minOneWay: 2,
  ),
];
