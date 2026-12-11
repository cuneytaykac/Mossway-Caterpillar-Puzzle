import '../../level/domain/level.dart';
import 'barrier_kind.dart';

/// Haritanın onluk bölümlere ayrılmış parçası. Bölge, ilk bölümünden bir
/// önceki bölüm bitmeden açılmaz; açıldığı an oyuncuya kartla duyurulur.
final class Region {
  const Region({required this.index, this.newRule});

  /// 1'den başlayan bölge numarası.
  final int index;

  /// Bu bölgede ilk kez karşılaşılan kural; yoksa null.
  final LevelRule? newRule;

  int get firstLevel => (index - 1) * Regions.levelsPerRegion + 1;

  int get lastLevel => index * Regions.levelsPerRegion;

  /// Bölgeyi açan bölüm: ilk bölümünden bir öncesi (ilk bölgede yok).
  int get unlockedBy => firstLevel - 1;

  /// Kilidi kapatan engel: kuralı olan bölgeler kendi malzemesini kullanır.
  BarrierKind get barrier => switch (newRule) {
        LevelRule.walls => BarrierKind.fence,
        LevelRule.tunnel => BarrierKind.log,
        LevelRule.slip => BarrierKind.dew,
        LevelRule.curl => BarrierKind.vine,
        _ => BarrierKind.thorn,
      };

  bool contains(int levelId) => levelId >= firstLevel && levelId <= lastLevel;

  /// [highestCompleted] bölümüne kadar oynamış oyuncu için açık mı?
  bool isUnlocked(int highestCompleted) =>
      index <= 1 || highestCompleted >= unlockedBy;

  /// Bölgede bitirilen bölüm sayısı (0..[levelsPerRegion]).
  int completedCount(int highestCompleted) =>
      (highestCompleted - firstLevel + 1).clamp(0, Regions.levelsPerRegion);
}

/// Bölge aritmetiği. Bölüm paketini tanımaz; kuralları [newRuleIn] ile
/// paketten okunur, böylece bölüm planı değişince burası değişmez.
abstract final class Regions {
  const Regions._();

  static const levelsPerRegion = 10;

  /// [levelId] hangi bölgeye düşer?
  static int indexOf(int levelId) => ((levelId - 1) ~/ levelsPerRegion) + 1;

  /// [levelCount] bölümlük paket kaç bölgeye bölünür?
  static int count(int levelCount) =>
      (levelCount + levelsPerRegion - 1) ~/ levelsPerRegion;

  /// Kuralı paketten okunmuş bölge.
  static Region at(int index, List<Level> levels) =>
      Region(index: index, newRule: newRuleIn(index, levels));

  static Region ofLevel(int levelId, List<Level> levels) =>
      at(indexOf(levelId), levels);

  /// [index] bölgesinde ilk kez görünen kural: bölgenin bölümlerinde olup
  /// daha önceki hiçbir bölümde olmayan ilk kural.
  static LevelRule? newRuleIn(int index, List<Level> levels) {
    final region = Region(index: index);
    final earlier = <LevelRule>{};
    final here = <LevelRule>{};
    for (final level in levels) {
      if (level.id < region.firstLevel) {
        earlier.addAll(level.rules);
      } else if (region.contains(level.id)) {
        here.addAll(level.rules);
      }
    }
    final fresh = here.difference(earlier)..remove(LevelRule.numbers);
    if (fresh.isEmpty) return null;
    // Kural sırası enum sırasıyla sabit kalsın; aynı bölgede iki yeni kural
    // çıkarsa hep aynısı duyurulur.
    for (final rule in LevelRule.values) {
      if (fresh.contains(rule)) return rule;
    }
    return null;
  }

  /// [levelId] bölümü bitince açılan bölge; açılan yoksa null.
  static Region? openedBy(int levelId, List<Level> levels) {
    if (levelId <= 0 || levelId % levelsPerRegion != 0) return null;
    final next = indexOf(levelId) + 1;
    if (next > count(levels.length)) return null;
    return at(next, levels);
  }

  static bool isLevelUnlocked(int levelId, int highestCompleted, List<Level> levels) =>
      at(indexOf(levelId), levels).isUnlocked(highestCompleted);
}
