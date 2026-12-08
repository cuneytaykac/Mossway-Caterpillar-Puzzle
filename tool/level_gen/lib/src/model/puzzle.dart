import 'grid.dart';
import 'wall.dart';

/// Oyuncuya gösterilen bulmaca: sayılar, çitler ve tek yönlü hücreler.
/// Değişmezdir; yeni ipucu eklemek [copyWith] ile yeni bir nesne üretir.
final class Puzzle {
  Puzzle({
    required this.grid,
    required List<int> numbers,
    Set<Wall> walls = const <Wall>{},
    Map<int, int> oneWay = const <int, int>{},
  })  : assert(numbers.length >= 2),
        numbers = List.unmodifiable(numbers),
        walls = Set.unmodifiable(walls),
        oneWay = Map.unmodifiable(oneWay);

  final Grid grid;

  /// Sayılı hücreler sırayla: `numbers[0]` = 1, son eleman = en büyük sayı.
  final List<int> numbers;

  final Set<Wall> walls;

  /// Tek yönlü hücre → bu hücreden sonra gidilmesi zorunlu hücre.
  final Map<int, int> oneWay;

  int get start => numbers.first;

  int get end => numbers.last;

  bool isWalled(int a, int b) => walls.contains(Wall(a, b));

  /// Çitlerle kesilmemiş komşular.
  List<int> openNeighbors(int cell) =>
      grid.neighbors(cell).where((n) => !isWalled(cell, n)).toList();

  Puzzle copyWith({
    List<int>? numbers,
    Set<Wall>? walls,
    Map<int, int>? oneWay,
  }) =>
      Puzzle(
        grid: grid,
        numbers: numbers ?? this.numbers,
        walls: walls ?? this.walls,
        oneWay: oneWay ?? this.oneWay,
      );
}
