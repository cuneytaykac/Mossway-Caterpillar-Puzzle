import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:tirtil/features/level/data/level_dto.dart';
import 'package:tirtil/features/level/domain/cell.dart';
import 'package:tirtil/features/level/domain/difficulty_tier.dart';
import 'package:tirtil/features/level/domain/level.dart';

void main() {
  test('pack_01.json okunur; her bölümün çözümü bütün hücrelerden geçer', () {
    final raw = File('assets/levels/pack_01.json').readAsStringSync();
    final levels =
        LevelPackDto.fromJson(jsonDecode(raw) as Map<String, dynamic>).toDomain();
    expect(levels, hasLength(200));
    for (final level in levels) {
      expect(level.solution.toSet(), hasLength(level.cellCount));
      expect(level.solution.first, level.start);
      expect(level.solution.last, level.end);
      for (var i = 1; i < level.solution.length; i++) {
        final a = level.solution[i - 1];
        final b = level.solution[i];
        if (level.isTunnelJump(a, b)) continue;
        expect(a.isAdjacentTo(b), isTrue);
        expect(level.hasWallBetween(a, b), isFalse);
        // Tünele komşudan girildiyse sıradaki hücre öbür uç olmalı.
        expect(level.isPendingTunnelEntry(level.solution.sublist(0, i)), isFalse);
      }
      for (var i = 1; i < level.solution.length - 1; i++) {
        final a = level.solution[i - 1];
        final b = level.solution[i];
        final c = level.solution[i + 1];
        if (level.isTunnelJump(a, b) || level.isTunnelJump(b, c)) continue;
        final straight = b.row - a.row == c.row - b.row && b.col - a.col == c.col - b.col;
        if (level.isSlip(b)) expect(straight, isTrue);
        if (level.isCurl(b)) expect(straight, isFalse);
      }
    }
    expect(levels.first.numbers.first, isA<Cell>());
    // Kelebek bölümleri (3, 6, 9…) yeni kural tanıtımı dışında üçlünün en zorudur.
    expect(levels[5].tier, DifficultyTier.hard);
    expect(levels.firstWhere((l) => l.rules.contains(LevelRule.tunnel)).id, 41);
    expect(levels.firstWhere((l) => l.rules.contains(LevelRule.slip)).id, 81);
    expect(levels.firstWhere((l) => l.rules.contains(LevelRule.curl)).id, 121);
    expect(levels.map((l) => l.size).reduce((a, b) => a > b ? a : b), 8);
  });
}
