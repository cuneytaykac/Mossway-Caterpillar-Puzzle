import 'dart:convert';
import 'dart:math';

import 'package:level_gen/level_gen.dart';
import 'package:test/test.dart';

void main() {
  const solver = BacktrackingSolver();
  const checker = SolutionChecker();
  final pipeline = buildDefaultPipeline();

  // Her bölüm konusundan birkaç örnek: tanıtım, kolay, orta, zor ve 8×8.
  const samples = [1, 2, 3, 4, 14, 15, 21, 24, 36, 41, 45, 57, 61, 64, 81, 84,
    99, 101, 113, 121, 124, 134, 141, 142, 176, 200];
  for (final id in samples) {
    final tier = specFor(id);
    test('${tier.name}: üretilen bölümler kurallara uyuyor', () {
      final random = Random(id);
      for (var i = 0; i < 2; i++) {
        final level = pipeline.generate(tier, random);
        final puzzle = level.puzzle;

        expect(puzzle.grid.size, tier.size);
        expect(checker.isValid(puzzle, level.solution), isTrue,
            reason: 'çözüm yolu bütün hücrelerden sırayla geçmeli');
        expect(solver.solve(puzzle).isUnique, isTrue, reason: 'tek çözüm');
        expect(tier.limits.allows(puzzle), isTrue);
        expect(puzzle.walls.length, greaterThanOrEqualTo(tier.minWalls));
        expect(puzzle.tunnels.length, tier.tunnels * 2);
        expect(puzzle.slip.length, greaterThanOrEqualTo(tier.minSlip));
        expect(puzzle.curl.length, greaterThanOrEqualTo(tier.minCurl));
        for (final cell in {...puzzle.slip, ...puzzle.curl}) {
          expect(cell, isNot(anyOf(puzzle.start, puzzle.end)));
        }
        for (final cell in puzzle.numbers) {
          expect(puzzle.isMarked(cell), isFalse, reason: 'böğürtlen işareti örtmemeli');
        }
        expect(level.difficulty, greaterThan(0));
      }
    });
  }

  test('paket düzeni: 200 bölüm, üçlü dalga, 8×8 yalnız zor bölümlerde', () {
    expect(pack01, hasLength(200));
    for (var id = 1; id <= 200; id++) {
      final spec = pack01[id - 1];
      if (spec.size == 8) {
        expect(id, greaterThan(60));
        expect(roleOf(id), LevelTier.hard);
      }
      if (isIntro(id)) expect(spec.tier, LevelTier.easy);
    }
    for (final start in chapterStart.values) {
      expect(isIntro(start), chapterOf(start).name.startsWith('mix') ? isFalse : isTrue);
    }
    expect(pack01.where((s) => s.minSlip > 0).first.name, startsWith('081'));
    expect(pack01.where((s) => s.minCurl > 0).first.name, startsWith('121'));
  });

  test('paket: her grupta zorluk artıyor, tekrar yok', () {
    final tiers = [
      for (final t in [specFor(4), specFor(14), specFor(24)])
        TierSpec(
          name: t.name,
          count: 3,
          size: t.size,
          minInteriorNumbers: t.minInteriorNumbers,
          maxInteriorNumbers: t.maxInteriorNumbers,
          clueWeights: t.clueWeights,
          limits: t.limits,
          candidatesPerLevel: 2,
          pick: Pick.spread,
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
    final tier = specFor(45);
    final levels = [pipeline.generate(tier, Random(9)).withTier(LevelTier.medium)];
    final json = jsonDecode(const PackWriter().encode(levels, seed: 9)) as Map<String, dynamic>;

    expect(json['format'], 3);
    expect(json['seed'], 9);
    final level = (json['levels'] as List<dynamic>).single as Map<String, dynamic>;
    expect(level['id'], 1);
    expect(level['size'], tier.size);
    expect((level['solution'] as List<dynamic>), hasLength(tier.size * tier.size));
    expect(level['rules'], contains('tunnel'));
    expect(level['tier'], 'medium');
    expect(level['slip'], isA<List<dynamic>>());
    expect(level['curl'], isA<List<dynamic>>());
    final tunnel = (level['tunnels'] as List<dynamic>).first as List<dynamic>;
    expect(tunnel, hasLength(2));
  });
}
