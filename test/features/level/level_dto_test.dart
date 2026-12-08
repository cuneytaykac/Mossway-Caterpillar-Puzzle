import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:tirtil/features/level/data/level_dto.dart';
import 'package:tirtil/features/level/domain/cell.dart';

void main() {
  test('pack_01.json okunur; her bölümün çözümü bütün hücrelerden geçer', () {
    final raw = File('assets/levels/pack_01.json').readAsStringSync();
    final levels =
        LevelPackDto.fromJson(jsonDecode(raw) as Map<String, dynamic>).toDomain();
    expect(levels, hasLength(50));
    for (final level in levels) {
      expect(level.solution.toSet(), hasLength(level.cellCount));
      expect(level.solution.first, level.start);
      expect(level.solution.last, level.end);
      for (var i = 1; i < level.solution.length; i++) {
        final a = level.solution[i - 1];
        final b = level.solution[i];
        expect(a.isAdjacentTo(b), isTrue);
        expect(level.hasWallBetween(a, b), isFalse);
      }
    }
    expect(levels.first.numbers.first, isA<Cell>());
  });
}
