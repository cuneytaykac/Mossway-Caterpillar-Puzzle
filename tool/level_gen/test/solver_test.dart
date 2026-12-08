import 'package:level_gen/level_gen.dart';
import 'package:test/test.dart';

void main() {
  const solver = BacktrackingSolver();
  const checker = SolutionChecker();
  const grid = Grid(3);

  // 3×3 ızgarada yılan yol:  0 1 2 / 5 4 3 / 6 7 8
  const snake = [0, 1, 2, 5, 4, 3, 6, 7, 8];

  test('yalnızca başlangıç ve bitiş verilince birden fazla çözüm bulur', () {
    final puzzle = Puzzle(grid: grid, numbers: [0, 8]);
    final result = solver.solve(puzzle);
    expect(result.solutions, hasLength(2));
    for (final s in result.solutions) {
      expect(checker.isValid(puzzle, s), isTrue);
    }
  });

  test('yeterli sayı verilince tek çözüm bulur', () {
    final puzzle = Puzzle(grid: grid, numbers: [0, 2, 3, 8]);
    final result = solver.solve(puzzle);
    expect(result.isUnique, isTrue);
    expect(result.solutions.single, snake);
  });

  test('çit, kapattığı geçidi kullanan çözümleri eler', () {
    final open = Puzzle(grid: grid, numbers: [0, 8]);
    final alternatives = solver.solve(open, limit: 100).solutions;
    final walled = open.copyWith(walls: {Wall(1, 4), Wall(4, 7)});
    for (final s in solver.solve(walled, limit: 100).solutions) {
      expect(alternatives, contains(s));
      for (var i = 1; i < s.length; i++) {
        expect(walled.isWalled(s[i - 1], s[i]), isFalse);
      }
    }
  });

  test('tek yönlü hücreden yalnızca okun yönünde çıkılır', () {
    final puzzle = Puzzle(grid: grid, numbers: [0, 8], oneWay: {1: 2});
    for (final s in solver.solve(puzzle, limit: 100).solutions) {
      final i = s.indexOf(1);
      expect(s[i + 1], 2);
    }
  });

  test('sayılar yalnızca sırayla ziyaret edilir', () {
    final puzzle = Puzzle(grid: grid, numbers: [0, 3, 2, 8]);
    for (final s in solver.solve(puzzle, limit: 100).solutions) {
      expect(s.indexOf(3), lessThan(s.indexOf(2)));
    }
  });

  test('çözümü olmayan bulmacada boş sonuç döner', () {
    // 3×3'te köşeden köşeye renk paritesi uygun; ortadan köşeye değil.
    final puzzle = Puzzle(grid: grid, numbers: [4, 3]);
    expect(solver.solve(puzzle).hasSolution, isFalse);
  });
}
