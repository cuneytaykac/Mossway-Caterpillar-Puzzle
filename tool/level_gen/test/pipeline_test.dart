import 'dart:convert';
import 'dart:math';

import 'package:level_gen/level_gen.dart';
import 'package:test/test.dart';

void main() {
  const solver = BacktrackingSolver();
  const checker = SolutionChecker();
  final pipeline = buildDefaultPipeline();

  for (final tier in pack01) {
    test('${tier.name}: üretilen bölümler kurallara uyuyor', () {
      final random = Random(tier.size * 31 + tier.count);
      for (var i = 0; i < 3; i++) {
        final level = pipeline.generate(tier, random);
        final puzzle = level.puzzle;

        expect(puzzle.grid.size, tier.size);
        expect(checker.isValid(puzzle, level.solution), isTrue,
            reason: 'çözüm yolu bütün hücrelerden sırayla geçmeli');
        expect(solver.solve(puzzle).isUnique, isTrue, reason: 'tek çözüm');
        expect(tier.limits.allows(puzzle), isTrue);
        expect(puzzle.walls.length, greaterThanOrEqualTo(tier.minWalls));
        expect(puzzle.oneWay.length, greaterThanOrEqualTo(tier.minOneWay));
        expect(level.difficulty, greaterThan(0));
      }
    });
  }

  test('paket: her grupta zorluk artıyor, tekrar yok', () {
    final tiers = [
      for (final t in pack01.take(3))
        TierSpec(
          name: t.name,
          count: 3,
          size: t.size,
          minInteriorNumbers: t.minInteriorNumbers,
          maxInteriorNumbers: t.maxInteriorNumbers,
          clueWeights: t.clueWeights,
          limits: t.limits,
          candidatesPerLevel: 2,
        ),
    ];
    final levels = PackBuilder(pipeline).build(tiers, Random(5));
    expect(levels, hasLength(9));
    for (var start = 0; start < 9; start += 3) {
      final slice = [
        for (final l in levels.sublist(start, start + 3)) l.difficulty,
      ];
      expect(slice, orderedEquals([...slice]..sort()));
      expect(levels[start].puzzle.grid.size, tiers[start ~/ 3].size);
    }
    expect(levels.map((l) => l.signature).toSet(), hasLength(9));
  });

  test('paket yazıcı oyunun okuyacağı JSON biçimini üretir', () {
    final tier = pack01.last;
    final levels = [pipeline.generate(tier, Random(9))];
    final json = jsonDecode(const PackWriter().encode(levels, seed: 9)) as Map<String, dynamic>;

    expect(json['format'], 1);
    expect(json['seed'], 9);
    final level = (json['levels'] as List<dynamic>).single as Map<String, dynamic>;
    expect(level['id'], 1);
    expect(level['size'], tier.size);
    expect((level['solution'] as List<dynamic>), hasLength(tier.size * tier.size));
    expect(level['rules'], contains('oneWay'));
    final oneWay = (level['oneWay'] as List<dynamic>).first as Map<String, dynamic>;
    expect(Direction.values.map((d) => d.name), contains(oneWay['dir']));
  });
}
