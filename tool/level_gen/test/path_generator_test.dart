import 'dart:math';

import 'package:level_gen/level_gen.dart';
import 'package:test/test.dart';

void main() {
  const generator = WarnsdorffPathGenerator();

  for (final size in [4, 5, 6, 7, 8]) {
    test('$size×$size: her hücreden tam bir kez geçen bitişik yol', () {
      final grid = Grid(size);
      final random = Random(size);
      for (var run = 0; run < 20; run++) {
        final path = generator.generate(grid, random);
        expect(path, hasLength(grid.cellCount));
        expect(path.toSet(), hasLength(grid.cellCount));
        for (var i = 1; i < path.length; i++) {
          expect(grid.areAdjacent(path[i - 1], path[i]), isTrue);
        }
      }
    });
  }

  test('aynı tohum aynı yolu üretir', () {
    const grid = Grid(6);
    expect(generator.generate(grid, Random(42)), generator.generate(grid, Random(42)));
  });

  test('sayı yerleştirici yolun başını ve sonunu kullanır, sırayı korur', () {
    const placer = SpacedNumberPlacer();
    final path = generator.generate(const Grid(6), Random(1));
    final numbers = placer.place(path, 4, Random(1));
    expect(numbers.first, path.first);
    expect(numbers.last, path.last);
    final positions = numbers.map(path.indexOf).toList();
    expect(positions, orderedEquals([...positions]..sort()));
    expect(numbers.toSet(), hasLength(numbers.length));
  });
}
