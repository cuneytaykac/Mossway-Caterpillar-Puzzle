import 'cell.dart';
import 'difficulty_tier.dart';
import 'wall.dart';

enum LevelRule { numbers, walls, tunnel, slip, curl }

/// Kütük tüneli: iki ucu olan içi boş kütük. Bir uca komşu kareden giren tırtıl
/// öbür uçtan çıkar.
typedef Tunnel = ({Cell a, Cell b});

/// Bir bölüm: ızgara, sırayla yenmesi gereken böğürtlenler, çitler,
/// kütük tünelleri, kaygan ve kıvrık yapraklar ve (ipucu için) çözüm yolu.
/// Değişmezdir.
final class Level {
  Level({
    required this.id,
    required this.size,
    required List<Cell> numbers,
    required List<Cell> solution,
    Set<Wall> walls = const <Wall>{},
    List<Tunnel> tunnels = const <Tunnel>[],
    Set<Cell> slip = const <Cell>{},
    Set<Cell> curl = const <Cell>{},
    Set<LevelRule> rules = const {LevelRule.numbers},
    this.difficulty = 0,
    this.tier = DifficultyTier.easy,
  })  : assert(numbers.length >= 2),
        numbers = List.unmodifiable(numbers),
        solution = List.unmodifiable(solution),
        walls = Set.unmodifiable(walls),
        tunnels = List.unmodifiable(tunnels),
        _partner = {
          for (final t in tunnels) ...{t.a: t.b, t.b: t.a},
        },
        _tunnelIndex = {
          for (var i = 0; i < tunnels.length; i++) ...{tunnels[i].a: i, tunnels[i].b: i},
        },
        slip = Set.unmodifiable(slip),
        curl = Set.unmodifiable(curl),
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
  /// Kütük tünelleri; sırası uçların rengini belirler.
  final List<Tunnel> tunnels;

  /// Kaygan yapraklar: tırtıl bu hücrede dönemez, düz geçer.
  final Set<Cell> slip;

  /// Kıvrık yapraklar: tırtıl bu hücrede düz geçemez, döner.
  final Set<Cell> curl;
  final Set<LevelRule> rules;
  final double difficulty;

  /// Bölümün üçlü içindeki zorluk etiketi.
  final DifficultyTier tier;
  final Map<Cell, int> _numberOf;
  final Map<Cell, Cell> _partner;
  final Map<Cell, int> _tunnelIndex;

  int get cellCount => size * size;

  Cell get start => numbers.first;

  Cell get end => numbers.last;

  int get lastNumber => numbers.length;

  bool contains(Cell cell) =>
      cell.row >= 0 && cell.row < size && cell.col >= 0 && cell.col < size;

  /// Hücredeki böğürtlenin numarası (1'den başlar); böğürtlen yoksa `null`.
  int? numberAt(Cell cell) => _numberOf[cell];

  bool hasWallBetween(Cell a, Cell b) => walls.contains(Wall(a, b));

  /// Hücre bir tünel ucuysa öbür uç; değilse `null`.
  Cell? tunnelPartnerOf(Cell cell) => _partner[cell];

  /// Hücrenin ait olduğu tünelin sırası (renk için); tünel ucu değilse `null`.
  int? tunnelIndexOf(Cell cell) => _tunnelIndex[cell];

  /// [from] → [to] adımı bir tünel geçişi mi?
  bool isTunnelJump(Cell from, Cell to) => _partner[from] == to;

  /// Yolun son hücresi, tünele komşudan girilmiş (öbür uca geçilmemiş) bir uç mu?
  bool isPendingTunnelEntry(List<Cell> path) {
    if (path.isEmpty) return false;
    final partner = _partner[path.last];
    if (partner == null) return false;
    return path.length < 2 || path[path.length - 2] != partner;
  }

  bool isSlip(Cell cell) => slip.contains(cell);

  bool isCurl(Cell cell) => curl.contains(cell);
}
