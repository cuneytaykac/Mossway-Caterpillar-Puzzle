import 'dart:math';

import '../model/grid.dart';

/// Izgaradaki her hücreden tam bir kez geçen bir yol (Hamilton yolu) üretir.
abstract interface class PathGenerator {
  List<int> generate(Grid grid, Random random);
}

/// Rastgele yürüyüş + geri izleme. Her adımda en az boş komşusu kalan hücre
/// önce denenir (Warnsdorff kuralı); [noise] bu sıralamaya rastgelelik katar,
/// böylece yollar hep kenara yapışan sarmallara dönüşmez.
final class WarnsdorffPathGenerator implements PathGenerator {
  const WarnsdorffPathGenerator({this.noise = 1.2, this.stepBudget = 20000});

  final double noise;

  /// Tek denemede izin verilen en fazla adım; aşılırsa yeni başlangıçla denenir.
  final int stepBudget;

  @override
  List<int> generate(Grid grid, Random random) {
    while (true) {
      final path = _tryOnce(grid, random);
      if (path != null) return path;
    }
  }

  List<int>? _tryOnce(Grid grid, Random random) {
    final visited = List<bool>.filled(grid.cellCount, false);
    final start = random.nextInt(grid.cellCount);
    final path = <int>[start];
    visited[start] = true;
    var steps = 0;

    int freeDegree(int cell) =>
        grid.neighbors(cell).where((n) => !visited[n]).length;

    bool extend() {
      if (path.length == grid.cellCount) return true;
      if (++steps > stepBudget) return false;

      final ranked = [
        for (final n in grid.neighbors(path.last))
          if (!visited[n]) (cell: n, key: freeDegree(n) + random.nextDouble() * noise),
      ]..sort((a, b) => a.key.compareTo(b.key));

      for (final candidate in ranked) {
        visited[candidate.cell] = true;
        path.add(candidate.cell);
        if (extend()) return true;
        path.removeLast();
        visited[candidate.cell] = false;
      }
      return false;
    }

    return extend() ? path : null;
  }
}
