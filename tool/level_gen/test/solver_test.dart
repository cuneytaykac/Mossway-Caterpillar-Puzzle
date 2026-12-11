import 'dart:math';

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

  test('tünele girilen uçtan öbür uca geçilir; tünelli yol geçerlidir', () {
    const g4 = Grid(4);
    const snake4 = [0, 1, 2, 3, 7, 6, 5, 4, 8, 9, 10, 11, 15, 14, 13, 12];
    TunneledPath? dug;
    for (var seed = 0; dug == null; seed++) {
      dug = const TunnelDigger().dig(g4, snake4, 1, Random(seed));
    }
    final path = dug.path;
    final puzzle = Puzzle(grid: g4, numbers: [path.first, path.last], tunnels: dug.tunnels);
    expect(checker.isValid(puzzle, path), isTrue);
    final solutions = solver.solve(puzzle, limit: 200).solutions;
    expect(solutions, contains(path));
    final (a, b) = (dug.tunnels.keys.first, dug.tunnels.values.first);
    for (final s in solutions) {
      expect(checker.isValid(puzzle, s), isTrue);
      expect((s.indexOf(a) - s.indexOf(b)).abs(), 1, reason: 'tünel uçları arka arkaya');
    }
  });

  test('kaygan yaprakta dönülmez: tek çözüm yılan yol kalır', () {
    // Yılan yol 1 numaralı hücreden düz geçer; öbür çözüm orada döner.
    final puzzle = Puzzle(grid: grid, numbers: [0, 8], slip: {1});
    final result = solver.solve(puzzle, limit: 100);
    expect(result.solutions, [snake]);
    expect(checker.isValid(puzzle, snake), isTrue);
  });

  test('kıvrık yaprakta düz geçilmez: yılan yol elenir', () {
    final puzzle = Puzzle(grid: grid, numbers: [0, 8], curl: {1});
    final result = solver.solve(puzzle, limit: 100);
    expect(result.solutions, hasLength(1));
    expect(result.solutions.single, isNot(snake));
    expect(checker.isValid(puzzle, snake), isFalse);
  });

  test('kaygan ya da kıvrık yaprak yolun başında ya da sonunda olamaz', () {
    expect(checker.isValid(Puzzle(grid: grid, numbers: [0, 8], slip: {0}), snake), isFalse);
    expect(checker.isValid(Puzzle(grid: grid, numbers: [0, 8], curl: {8}), snake), isFalse);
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
