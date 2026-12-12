import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mossway/features/level/data/level_dto.dart';
import 'package:mossway/features/level/domain/cell.dart';
import 'package:mossway/features/level/domain/difficulty_tier.dart';
import 'package:mossway/features/level/domain/level.dart';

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

  test('bir kural tanıtıldıktan sonra hiçbir bölgede kaybolmaz', () {
    final levels = _pack();
    const introducedAt = {
      LevelRule.walls: 21,
      LevelRule.tunnel: 41,
      LevelRule.slip: 81,
      LevelRule.curl: 121,
    };
    for (final entry in introducedAt.entries) {
      final firstRegion = (entry.value - 1) ~/ 10 + 1;
      for (var region = firstRegion; region <= 20; region++) {
        final inRegion = levels.where(
          (l) => l.id > (region - 1) * 10 && l.id <= region * 10,
        );
        expect(
          inRegion.any((l) => l.rules.contains(entry.key)),
          isTrue,
          reason: '${entry.key.name} kuralı $region. bölgede hiç geçmiyor',
        );
      }
    }
  });

  test('final: son bölgede dört kuralın birden olduğu bölümler var', () {
    final levels = _pack();
    const all = {LevelRule.walls, LevelRule.tunnel, LevelRule.slip, LevelRule.curl};
    final four = levels.where((l) => l.rules.containsAll(all)).toList();
    expect(four, isNotEmpty);
    // Dört kural finale özel: daha erken bir bölümde bir arada çıkmaz.
    expect(four.map((l) => l.id).reduce((a, b) => a < b ? a : b), greaterThan(190));
  });
}

List<Level> _pack() => LevelPackDto.fromJson(
      jsonDecode(File('assets/levels/pack_01.json').readAsStringSync())
          as Map<String, dynamic>,
    ).toDomain();
