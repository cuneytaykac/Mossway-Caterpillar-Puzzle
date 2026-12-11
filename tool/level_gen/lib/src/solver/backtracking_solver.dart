import '../model/puzzle.dart';
import 'solver.dart';

/// Derinlik öncelikli arama ve iki budama ile bütün çözümleri arar:
/// 1. Boş hücreler başla birlikte tek parça kalmalı.
/// 2. Son sayı dışındaki hiçbir boş hücre çıkmaza (ikiden az geçit) düşmemeli.
/// Tüneller, kaygan ve kıvrık yapraklar baştan çıkılabilecek hücreleri daraltır.
final class BacktrackingSolver implements Solver {
  const BacktrackingSolver();

  @override
  SolveResult solve(Puzzle puzzle, {int limit = 2}) {
    final search = _Search(puzzle, limit);
    search.run();
    return SolveResult(solutions: search.solutions, nodes: search.nodes);
  }
}

/// Tek bir aramanın durumu. Dışarıya açılmaz; [BacktrackingSolver] her çağrıda
/// yenisini kurar.
final class _Search {
  _Search(this.puzzle, this.limit)
      : cellCount = puzzle.grid.cellCount,
        adjacency = [
          for (var c = 0; c < puzzle.grid.cellCount; c++) puzzle.openNeighbors(c),
        ],
        rank = {
          for (var i = 0; i < puzzle.numbers.length; i++) puzzle.numbers[i]: i,
        },
        visited = List<bool>.filled(puzzle.grid.cellCount, false),
        seenStamp = List<int>.filled(puzzle.grid.cellCount, 0);

  final Puzzle puzzle;
  final int limit;
  final int cellCount;
  final List<List<int>> adjacency;
  final Map<int, int> rank;
  final List<bool> visited;
  final List<int> seenStamp;
  final List<int> path = [];
  final List<List<int>> solutions = [];
  final List<int> stack = [];
  int nodes = 0;
  int stamp = 0;

  void run() {
    final start = puzzle.start;
    visited[start] = true;
    path.add(start);
    final allCells = List<int>.generate(cellCount, (i) => i);
    if (_noDeadEnds(allCells, start) && _isConnected(start)) {
      _extend(1);
    }
  }

  void _extend(int nextRank) {
    if (solutions.length >= limit) return;
    nodes++;
    final head = path.last;
    if (path.length == cellCount) {
      if (head == puzzle.end) solutions.add(List.of(path));
      return;
    }

    for (final next in _exitsFrom(head)) {
      if (visited[next]) continue;
      final r = rank[next];
      if (r != null) {
        if (r != nextRank) continue;
        if (next == puzzle.end && path.length != cellCount - 1) continue;
      }

      visited[next] = true;
      path.add(next);
      if (_noDeadEnds(adjacency[head], next) && _isConnected(next)) {
        _extend(r != null ? nextRank + 1 : nextRank);
      }
      path.removeLast();
      visited[next] = false;
      if (solutions.length >= limit) return;
    }
  }

  /// Baştan gidilebilecek komşular: çitler, tüneller, kaygan ve kıvrık yapraklar.
  Iterable<int> _exitsFrom(int head) {
    final open = adjacency[head];
    final previous = path.length < 2 ? null : path[path.length - 2];
    final other = puzzle.tunnels[head];
    // Tünele komşudan girildiyse öbür uçtan çıkılır.
    if (other != null && previous != other) return [other];
    if (previous == null) return open;
    final grid = puzzle.grid;
    if (puzzle.slip.contains(head)) {
      return open.where((n) => grid.isStraight(previous, head, n));
    }
    if (puzzle.curl.contains(head)) {
      return open.where((n) => !grid.isStraight(previous, head, n));
    }
    return open;
  }

  /// [cells] içindeki boş hücrelerin yeterli geçidi var mı? Baş hücre geçit sayılır.
  bool _noDeadEnds(List<int> cells, int head) {
    for (final cell in cells) {
      if (visited[cell]) continue;
      var exits = 0;
      for (final n in adjacency[cell]) {
        if (!visited[n] || n == head) exits++;
      }
      final needed = cell == puzzle.end ? 1 : 2;
      if (exits < needed) return false;
    }
    return true;
  }

  /// Bütün boş hücrelere baştan, boş hücreler üzerinden ulaşılabiliyor mu?
  bool _isConnected(int head) {
    stamp++;
    seenStamp[head] = stamp;
    stack
      ..clear()
      ..add(head);
    var reached = 0;
    while (stack.isNotEmpty) {
      final cell = stack.removeLast();
      for (final n in adjacency[cell]) {
        if (!visited[n] && seenStamp[n] != stamp) {
          seenStamp[n] = stamp;
          reached++;
          stack.add(n);
        }
      }
    }
    return reached == cellCount - path.length;
  }
}
