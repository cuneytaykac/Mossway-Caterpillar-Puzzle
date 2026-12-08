import '../../level/domain/cell.dart';
import '../../level/domain/direction.dart';
import '../../level/domain/level.dart';
import '../../level/domain/wall.dart';

/// Yeni kural kartındaki küçük örnek tarlalar (3×3). Oyunun kendi çizim
/// sınıflarıyla çizilir; böylece kart, oyunda görülenin aynısını gösterir.
abstract final class RuleDemos {
  /// Örnek bölüm ve tırtılın o ana kadar yediği yol.
  static ({Level level, List<Cell> path}) forRule(LevelRule rule) => switch (rule) {
        LevelRule.walls => _walls,
        LevelRule.oneWay => _oneWay,
        LevelRule.numbers => _oneWay,
      };

  /// Tırtıl soldan yukarı çıkmış; sağdaki çit yüzünden aşağı dönüp dolaşacak.
  static final _walls = (
    level: Level(
      id: 0,
      size: 3,
      numbers: const [Cell(2, 0), Cell(0, 2)],
      solution: const [
        Cell(2, 0), Cell(1, 0), Cell(0, 0), Cell(0, 1), Cell(1, 1),
        Cell(2, 1), Cell(2, 2), Cell(1, 2), Cell(0, 2),
      ],
      walls: {
        Wall(const Cell(1, 0), const Cell(1, 1)),
        Wall(const Cell(0, 1), const Cell(0, 2)),
      },
      rules: const {LevelRule.numbers, LevelRule.walls},
    ),
    path: const [Cell(2, 0), Cell(1, 0), Cell(0, 0), Cell(0, 1)],
  );

  /// Tasarımdaki örnek: tırtıl üstten gelip oklu yapraktan aşağı, sonra sola dönmüş.
  static final _oneWay = (
    level: Level(
      id: 0,
      size: 3,
      numbers: const [Cell(0, 0), Cell(2, 2)],
      solution: const [
        Cell(0, 0), Cell(0, 1), Cell(0, 2), Cell(1, 2), Cell(1, 1),
        Cell(1, 0), Cell(2, 0), Cell(2, 1), Cell(2, 2),
      ],
      oneWay: {const Cell(0, 2): Direction.down},
      rules: const {LevelRule.numbers, LevelRule.oneWay},
    ),
    path: const [Cell(0, 0), Cell(0, 1), Cell(0, 2), Cell(1, 2), Cell(1, 1)],
  );
}
