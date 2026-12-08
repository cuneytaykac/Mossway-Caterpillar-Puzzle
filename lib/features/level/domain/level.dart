import 'cell.dart';
import 'direction.dart';
import 'wall.dart';

enum LevelRule { numbers, walls, oneWay }

/// Bir bölüm: ızgara, sırayla yenmesi gereken böğürtlenler, çitler,
/// tek yönlü yapraklar ve (ipucu için) çözüm yolu. Değişmezdir.
final class Level {
  Level({
    required this.id,
    required this.size,
    required List<Cell> numbers,
    required List<Cell> solution,
    Set<Wall> walls = const <Wall>{},
    Map<Cell, Direction> oneWay = const <Cell, Direction>{},
    Set<LevelRule> rules = const {LevelRule.numbers},
    this.difficulty = 0,
  })  : assert(numbers.length >= 2),
        numbers = List.unmodifiable(numbers),
        solution = List.unmodifiable(solution),
        walls = Set.unmodifiable(walls),
        oneWay = Map.unmodifiable(oneWay),
        rules = Set.unmodifiable(rules),
        _numberOf = {
          for (var i = 0; i < numbers.length; i++) numbers[i]: i + 1,
        };

  final int id;
  final int size;

  /// Böğürtlenler sırayla: `numbers[0]` 1 numaralı böğürtlendir.
  final List<Cell> numbers;
  final List<Cell> solution;
  final Set<Wall> walls;
  final Map<Cell, Direction> oneWay;
  final Set<LevelRule> rules;
  final double difficulty;
  final Map<Cell, int> _numberOf;

  int get cellCount => size * size;

  Cell get start => numbers.first;

  Cell get end => numbers.last;

  int get lastNumber => numbers.length;

  bool contains(Cell cell) =>
      cell.row >= 0 && cell.row < size && cell.col >= 0 && cell.col < size;

  /// Hücredeki böğürtlenin numarası (1'den başlar); böğürtlen yoksa `null`.
  int? numberAt(Cell cell) => _numberOf[cell];

  bool hasWallBetween(Cell a, Cell b) => walls.contains(Wall(a, b));

  /// Tek yönlü yaprağın zorunlu çıkış yönü; tek yönlü değilse `null`.
  Direction? exitDirectionOf(Cell cell) => oneWay[cell];
}
