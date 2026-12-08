import 'dart:math';

import '../../level/domain/cell.dart';
import '../../level/domain/level.dart';

final class Hint {
  const Hint({required this.keepLength, required this.cells});

  /// Yolun çözümle uyuşan kısmının uzunluğu. Oyuncu çözümden saptıysa yol
  /// buraya kadar kısaltılır.
  final int keepLength;

  /// Sonra yenmesi gereken hücreler.
  final List<Cell> cells;
}

/// Çözüm yolundan sıradaki birkaç hücreyi bulur.
final class HintFinder {
  const HintFinder({this.length = 3});

  final int length;

  Hint find(Level level, List<Cell> path) {
    final solution = level.solution;
    var keep = 0;
    while (keep < path.length && keep < solution.length && path[keep] == solution[keep]) {
      keep++;
    }
    keep = max(keep, 1);
    final end = min(keep + length, solution.length);
    return Hint(keepLength: keep, cells: List.unmodifiable(solution.sublist(keep, end)));
  }
}
