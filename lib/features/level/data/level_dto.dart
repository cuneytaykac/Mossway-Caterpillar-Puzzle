import '../domain/cell.dart';
import '../domain/direction.dart';
import '../domain/level.dart';
import '../domain/wall.dart';

/// Paket JSON'unu (format 1, tool/level_gen üretir) domain modeline çevirir.
/// JSON biçimi değişirse yalnızca bu dosya değişir.
final class LevelPackDto {
  const LevelPackDto({required this.format, required this.levels});

  factory LevelPackDto.fromJson(Map<String, dynamic> json) {
    final format = json['format'] as int;
    if (format != supportedFormat) {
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

  static const int supportedFormat = 1;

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
    required this.oneWay,
    required this.solution,
    required this.difficulty,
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
        oneWay: [
          for (final o in json['oneWay'] as List<dynamic>) _oneWay(o),
        ],
        solution: _cells(json['solution']),
        difficulty: (json['difficulty'] as num).toDouble(),
      );

  final int id;
  final int size;
  final List<String> rules;
  final List<Cell> numbers;
  final List<List<int>> walls;
  final List<({Cell cell, String dir})> oneWay;
  final List<Cell> solution;
  final double difficulty;

  Level toDomain() => Level(
        id: id,
        size: size,
        numbers: numbers,
        solution: solution,
        walls: {
          for (final w in walls) Wall(Cell(w[0], w[1]), Cell(w[2], w[3])),
        },
        oneWay: {
          for (final o in oneWay) o.cell: Direction.values.byName(o.dir),
        },
        rules: {
          for (final r in rules)
            if (_ruleNames.containsKey(r)) _ruleNames[r]!,
        },
        difficulty: difficulty,
      );

  static const _ruleNames = {
    'numbers': LevelRule.numbers,
    'walls': LevelRule.walls,
    'oneWay': LevelRule.oneWay,
  };

  static Cell _cell(Object? json) {
    final rc = json as List<dynamic>;
    return Cell(rc[0] as int, rc[1] as int);
  }

  static ({Cell cell, String dir}) _oneWay(Object? json) {
    final map = json as Map<String, dynamic>;
    return (cell: _cell(map['cell']), dir: map['dir'] as String);
  }

  static List<Cell> _cells(Object? json) =>
      [for (final rc in json as List<dynamic>) _cell(rc)];
}
