import 'grid.dart';
import 'wall.dart';

/// Oyuncuya gösterilen bulmaca: sayılar, çitler, kütük tünelleri, kaygan ve
/// kıvrık yapraklar. Değişmezdir; yeni ipucu eklemek [copyWith] ile yeni bir nesne üretir.
final class Puzzle {
  Puzzle({
    required this.grid,
    required List<int> numbers,
    Set<Wall> walls = const <Wall>{},
    Map<int, int> tunnels = const <int, int>{},
    Set<int> slip = const <int>{},
    Set<int> curl = const <int>{},
  })  : assert(numbers.length >= 2),
        numbers = List.unmodifiable(numbers),
        walls = Set.unmodifiable(walls),
        tunnels = Map.unmodifiable(tunnels),
        slip = Set.unmodifiable(slip),
        curl = Set.unmodifiable(curl);

  final Grid grid;

  /// Sayılı hücreler sırayla: `numbers[0]` = 1, son eleman = en büyük sayı.
  final List<int> numbers;

  final Set<Wall> walls;

  /// Kütük tünelinin iki ucu, iki yönlü: `tunnels[a] == b` ve `tunnels[b] == a`.
  /// Bir uca komşudan girilirse sıradaki hücre mutlaka öbür uçtur.
  final Map<int, int> tunnels;

  /// Kaygan yapraklar: tırtıl bu hücrede dönemez, düz geçer.
  final Set<int> slip;

  /// Kıvrık yapraklar: tırtıl bu hücrede düz geçemez, döner.
  final Set<int> curl;

  int get start => numbers.first;

  int get end => numbers.last;

  bool isWalled(int a, int b) => walls.contains(Wall(a, b));

  /// Hücrede tünel ucu, kaygan ya da kıvrık işaret var mı? Bir hücreye tek
  /// işaret konur (görsel çakışma olmasın).
  bool isMarked(int cell) =>
      tunnels.containsKey(cell) || slip.contains(cell) || curl.contains(cell);

  /// Çitlerle kesilmemiş komşular ve (tünel ucuysa) tünelin öbür ucu.
  List<int> openNeighbors(int cell) => [
        ...grid.neighbors(cell).where((n) => !isWalled(cell, n)),
        if (tunnels[cell] case final other?) other,
      ];

  Puzzle copyWith({
    List<int>? numbers,
    Set<Wall>? walls,
    Map<int, int>? tunnels,
    Set<int>? slip,
    Set<int>? curl,
  }) =>
      Puzzle(
        grid: grid,
        numbers: numbers ?? this.numbers,
        walls: walls ?? this.walls,
        tunnels: tunnels ?? this.tunnels,
        slip: slip ?? this.slip,
        curl: curl ?? this.curl,
      );
}
