import '../domain/cell.dart';
import '../domain/difficulty_tier.dart';
import '../domain/level.dart';
import '../domain/wall.dart';

/// Paket JSON'unu (format 3, tool/level_gen üretir) domain modeline çevirir.
/// Format 3: `tier`, `tunnels`, `slip`, `curl`. Eski biçimdeki paketler okunmaz.
/// JSON biçimi değişirse yalnızca bu dosya değişir.
final class LevelPackDto {
  const LevelPackDto({required this.format, required this.levels});

  factory LevelPackDto.fromJson(Map<String, dynamic> json) {
    final format = json['format'] as int;
    if (!supportedFormats.contains(format)) {
      throw FormatException('Desteklenmeyen bölüm biçimi: $format');
    }
    return LevelPackDto(
      format: format,
      levels: [
        for (final item in json['levels'] as List<dynamic>)
          LevelDto.fromJson(item as Map<String, dynamic>),
      ],
    );
  }

  static const Set<int> supportedFormats = {3};

  final int format;
  final List<LevelDto> levels;

  List<Level> toDomain() => [for (final l in levels) l.toDomain()];
}

final class LevelDto {
  const LevelDto({
    required this.id,
    required this.size,
    required this.rules,
    required this.numbers,
    required this.walls,
    required this.tunnels,
    required this.slip,
    required this.curl,
    required this.solution,
    required this.difficulty,
    required this.tier,
  });

  factory LevelDto.fromJson(Map<String, dynamic> json) => LevelDto(
        id: json['id'] as int,
        size: json['size'] as int,
        rules: [for (final r in json['rules'] as List<dynamic>) r as String],
        numbers: _cells(json['numbers']),
        walls: [
          for (final w in json['walls'] as List<dynamic>)
            [for (final v in w as List<dynamic>) v as int],
        ],
        tunnels: [
          for (final t in json['tunnels'] as List<dynamic>? ?? const <dynamic>[]) _tunnel(t),
        ],
        slip: _cells(json['slip'] ?? const <dynamic>[]),
        curl: _cells(json['curl'] ?? const <dynamic>[]),
        solution: _cells(json['solution']),
        difficulty: (json['difficulty'] as num).toDouble(),
        tier: json['tier'] as String?,
      );

  final int id;
  final int size;
  final List<String> rules;
  final List<Cell> numbers;
  final List<List<int>> walls;
  final List<Tunnel> tunnels;
  final List<Cell> slip;
  final List<Cell> curl;
  final List<Cell> solution;
  final double difficulty;

  /// `easy`, `medium` ya da `hard`.
  final String? tier;

  Level toDomain() => Level(
        id: id,
        size: size,
        numbers: numbers,
        solution: solution,
        walls: {
          for (final w in walls) Wall(Cell(w[0], w[1]), Cell(w[2], w[3])),
        },
        tunnels: tunnels,
        slip: slip.toSet(),
        curl: curl.toSet(),
        rules: {
          for (final r in rules)
            if (_ruleNames.containsKey(r)) _ruleNames[r]!,
        },
        difficulty: difficulty,
        tier: tier == null
            ? DifficultyTier.ofPosition(id)
            : DifficultyTier.values.byName(tier!),
      );

  static const _ruleNames = {
    'numbers': LevelRule.numbers,
    'walls': LevelRule.walls,
    'tunnel': LevelRule.tunnel,
    'slip': LevelRule.slip,
    'curl': LevelRule.curl,
  };

  static Cell _cell(Object? json) {
    final rc = json as List<dynamic>;
    return Cell(rc[0] as int, rc[1] as int);
  }

  static Tunnel _tunnel(Object? json) {
    final ends = json as List<dynamic>;
    return (a: _cell(ends[0]), b: _cell(ends[1]));
  }

  static List<Cell> _cells(Object? json) =>
      [for (final rc in json as List<dynamic>) _cell(rc)];
}
