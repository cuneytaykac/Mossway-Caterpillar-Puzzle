import 'dart:convert';

import '../model/generated_level.dart';

/// Paketi oyunun okuyacağı JSON biçimine çevirir. Her bölüm tek satırdır,
/// böylece git farkları okunur kalır.
///
/// Biçim (format 1):
/// ```json
/// { "format": 1, "seed": 7, "levels": [
///   { "id": 1, "size": 4, "rules": ["numbers"],
///     "numbers": [[r, c], ...],          // sırayla 1, 2, 3...
///     "walls": [[r1, c1, r2, c2], ...],  // iki komşu hücre arası çit
///     "oneWay": [{"cell": [r, c], "dir": "right"}],
///     "solution": [[r, c], ...],
///     "difficulty": 23.4 } ] }
/// ```
final class PackWriter {
  const PackWriter();

  static const int format = 1;

  Map<String, Object?> levelToJson(GeneratedLevel level, int id) {
    final puzzle = level.puzzle;
    final grid = puzzle.grid;
    final walls = puzzle.walls.toList()
      ..sort((x, y) => x.a != y.a ? x.a.compareTo(y.a) : x.b.compareTo(y.b));
    final oneWayCells = puzzle.oneWay.keys.toList()..sort();
    return {
      'id': id,
      'size': grid.size,
      'rules': level.rules,
      'numbers': [for (final c in puzzle.numbers) grid.toRowCol(c)],
      'walls': [
        for (final w in walls) [...grid.toRowCol(w.a), ...grid.toRowCol(w.b)],
      ],
      'oneWay': [
        for (final c in oneWayCells)
          {
            'cell': grid.toRowCol(c),
            'dir': grid.directionBetween(c, puzzle.oneWay[c]!).name,
          },
      ],
      'solution': [for (final c in level.solution) grid.toRowCol(c)],
      'difficulty': level.difficulty,
    };
  }

  String encode(List<GeneratedLevel> levels, {required int seed}) {
    final lines = [
      for (var i = 0; i < levels.length; i++)
        '    ${jsonEncode(levelToJson(levels[i], i + 1))}',
    ];
    return '{\n'
        '  "format": $format,\n'
        '  "seed": $seed,\n'
        '  "levels": [\n'
        '${lines.join(',\n')}\n'
        '  ]\n'
        '}\n';
  }
}
