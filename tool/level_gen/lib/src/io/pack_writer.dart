import 'dart:convert';

import '../model/generated_level.dart';

/// Paketi oyunun okuyacağı JSON biçimine çevirir. Her bölüm tek satırdır,
/// böylece git farkları okunur kalır.
///
/// Biçim (format 3; tek yönlü yapraklar kaldırıldı, `tunnels` eklendi):
/// ```json
/// { "format": 2, "seed": 7, "levels": [
///   { "id": 1, "size": 4, "tier": "easy", "rules": ["numbers"],
///     "numbers": [[r, c], ...],          // sırayla 1, 2, 3...
///     "walls": [[r1, c1, r2, c2], ...],  // iki komşu hücre arası çit
///     "tunnels": [[[r1, c1], [r2, c2]], ...], // kütük tünelinin iki ucu
///     "slip": [[r, c], ...],             // kaygan yapraklar
///     "curl": [[r, c], ...],             // kıvrık yapraklar
///     "solution": [[r, c], ...],
///     "difficulty": 23.4 } ] }
/// ```
final class PackWriter {
  const PackWriter();

  static const int format = 3;

  Map<String, Object?> levelToJson(GeneratedLevel level, int id) {
    final puzzle = level.puzzle;
    final grid = puzzle.grid;
    final walls = puzzle.walls.toList()
      ..sort((x, y) => x.a != y.a ? x.a.compareTo(y.a) : x.b.compareTo(y.b));
    final tunnelEnds = [for (final e in puzzle.tunnels.entries) if (e.key < e.value) e.key]..sort();
    final slip = puzzle.slip.toList()..sort();
    final curl = puzzle.curl.toList()..sort();
    return {
      'id': id,
      'size': grid.size,
      'tier': level.tier.name,
      'rules': level.rules,
      'numbers': [for (final c in puzzle.numbers) grid.toRowCol(c)],
      'walls': [
        for (final w in walls) [...grid.toRowCol(w.a), ...grid.toRowCol(w.b)],
      ],
      'tunnels': [
        for (final a in tunnelEnds) [grid.toRowCol(a), grid.toRowCol(puzzle.tunnels[a]!)],
      ],
      'slip': [for (final c in slip) grid.toRowCol(c)],
      'curl': [for (final c in curl) grid.toRowCol(c)],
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
