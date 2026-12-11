import '../../level/domain/cell.dart';
import '../../level/domain/level.dart';
import '../../level/domain/wall.dart';

/// Yeni kural kartındaki küçük örnek tarlalar (3×3). Oyunun kendi çizim
/// sınıflarıyla çizilir; böylece kart, oyunda görülenin aynısını gösterir.
abstract final class RuleDemos {
  /// Örnek bölüm ve tırtılın o ana kadar yediği yol.
  static ({Level level, List<Cell> path}) forRule(LevelRule rule) => switch (rule) {
        LevelRule.walls => _walls,
        LevelRule.tunnel => _tunnel,
        LevelRule.slip => _slip,
        LevelRule.curl => _curl,
        LevelRule.numbers => _walls,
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

  /// Tırtıl sağ üstteki kütüğe girmiş, aynı renkli sol alttaki uçtan çıkıp
  /// sağa doğru devam etmiş.
  static final _tunnel = (
    level: Level(
      id: 0,
      size: 3,
      numbers: const [Cell(0, 0), Cell(1, 2)],
      solution: const [
        Cell(0, 0), Cell(1, 0), Cell(1, 1), Cell(0, 1), Cell(0, 2),
        Cell(2, 0), Cell(2, 1), Cell(2, 2), Cell(1, 2),
      ],
      tunnels: const [(a: Cell(0, 2), b: Cell(2, 0))],
      rules: const {LevelRule.numbers, LevelRule.tunnel},
    ),
    path: const [
      Cell(0, 0), Cell(1, 0), Cell(1, 1), Cell(0, 1), Cell(0, 2), Cell(2, 0), Cell(2, 1),
    ],
  );

  /// Tırtıl üstten dolaşıp sağdan kaygan yaprağa girmiş, dönmeden düz sola geçmiş.
  static final _slip = (
    level: Level(
      id: 0,
      size: 3,
      numbers: const [Cell(0, 0), Cell(2, 2)],
      solution: const [
        Cell(0, 0), Cell(0, 1), Cell(0, 2), Cell(1, 2), Cell(1, 1),
        Cell(1, 0), Cell(2, 0), Cell(2, 1), Cell(2, 2),
      ],
      slip: {const Cell(1, 1)},
      rules: const {LevelRule.numbers, LevelRule.slip},
    ),
    path: const [Cell(0, 0), Cell(0, 1), Cell(0, 2), Cell(1, 2), Cell(1, 1), Cell(1, 0)],
  );

  /// Tırtıl alttan kıvrık yaprağa girmiş, düz gidemediği için sola dönmüş.
  static final _curl = (
    level: Level(
      id: 0,
      size: 3,
      numbers: const [Cell(0, 0), Cell(2, 0)],
      solution: const [
        Cell(0, 0), Cell(0, 1), Cell(0, 2), Cell(1, 2), Cell(2, 2),
        Cell(2, 1), Cell(1, 1), Cell(1, 0), Cell(2, 0),
      ],
      curl: {const Cell(1, 1)},
      rules: const {LevelRule.numbers, LevelRule.curl},
    ),
    path: const [
      Cell(0, 0), Cell(0, 1), Cell(0, 2), Cell(1, 2), Cell(2, 2),
      Cell(2, 1), Cell(1, 1), Cell(1, 0),
    ],
  );
}
