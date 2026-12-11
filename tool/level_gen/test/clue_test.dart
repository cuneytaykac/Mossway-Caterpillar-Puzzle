import 'package:level_gen/level_gen.dart';
import 'package:test/test.dart';

void main() {
  const solver = BacktrackingSolver();
  const checker = SolutionChecker();
  const grid = Grid(4);
  // 4×4 ızgarada satır satır kıvrılan yol (hücre indeksi = satır * 4 + sütun).
  const intended = [0, 1, 2, 3, 7, 6, 5, 4, 8, 9, 10, 11, 15, 14, 13, 12];

  /// Amaçlanan çözümden en geç ayrılan ikinci çözüm; ayrılma hücresi sayısız olsun diye.
  (Puzzle, Divergence) setUpDivergence() {
    final puzzle = Puzzle(grid: grid, numbers: [0, 12]);
    final divergences = [
      for (final s in solver.solve(puzzle, limit: 100).solutions)
        if (s.join(',') != intended.join(',')) Divergence.between(intended, s),
    ]..sort((a, b) => b.index.compareTo(a.index));
    return (puzzle, divergences.first);
  }

  final strategies = <ClueStrategy>[
    const NumberClue(),
    const WallClue(),
  ];

  /// Kaygan ve kıvrık ipuçları her ayrılmada kullanılamaz (iki yol da aynı
  /// biçimde geçebilir); bu yüzden kullanılabildikleri bir ayrılma aranır.
  for (final strategy in const <ClueStrategy>[SlipClue(), CurlClue()]) {
    test('${strategy.kind.name}: ikinci çözümü eler, amaçlananı korur', () {
      final puzzle = Puzzle(grid: grid, numbers: [0, 12]);
      var applied = 0;
      for (final s in solver.solve(puzzle, limit: 100).solutions) {
        if (s.join(',') == intended.join(',')) continue;
        final next = strategy.apply(puzzle, Divergence.between(intended, s));
        if (next == null) continue;
        applied++;
        expect(checker.isValid(next, intended), isTrue);
        expect(checker.isValid(next, s), isFalse);
        final marks = {...next.slip, ...next.curl};
        expect(marks, isNot(contains(0)));
        expect(marks, isNot(contains(12)));
      }
      expect(applied, greaterThan(0));
    });
  }

  for (final strategy in strategies) {
    test('${strategy.kind.name}: ikinci çözümü eler, amaçlananı korur', () {
      final (puzzle, divergence) = setUpDivergence();
      final next = strategy.apply(puzzle, divergence);
      expect(next, isNotNull);
      expect(checker.isValid(next!, intended), isTrue);
      expect(checker.isValid(next, divergence.alternative), isFalse);
    });
  }

  test('tek çözüm zorlayıcı, bulmacayı tek çözümlü hale getirir', () {
    final enforcer = UniquenessEnforcer(solver: solver, strategies: strategies);
    final result = enforcer.enforce(
      Puzzle(grid: grid, numbers: [0, 12]),
      intended,
      weights: {ClueKind.number: 1, ClueKind.wall: 1},
      limits: const ClueLimits(maxNumbers: 16, maxWalls: 16),
      random: _FixedRandom(),
    );
    expect(result, isNotNull);
    expect(solver.solve(result!.puzzle).solutions.single, intended);
  });

  test('sınır aşılırsa null döner', () {
    final enforcer = UniquenessEnforcer(solver: solver, strategies: strategies);
    final result = enforcer.enforce(
      Puzzle(grid: grid, numbers: [0, 12]),
      intended,
      weights: {ClueKind.number: 1},
      limits: const ClueLimits(maxNumbers: 2),
      random: _FixedRandom(),
    );
    expect(result, isNull);
  });
}

/// Testte rastgeleliği sabitler.
final class _FixedRandom implements Random {
  @override
  bool nextBool() => false;

  @override
  double nextDouble() => 0.5;

  @override
  int nextInt(int max) => 0;
}
