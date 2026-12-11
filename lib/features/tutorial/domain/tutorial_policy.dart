import '../../level/domain/level.dart';

/// Öğretici ve yeni kural tanıtımlarının kuralları.
abstract final class TutorialPolicy {
  /// İlk kaç bölüm öğretici sayılır.
  static const tutorialLevels = 3;

  /// El işaretinin gösterildiği bölüm ve kaç hamle boyunca gösterileceği.
  static const handLevel = 1;
  static const handMoves = 3;

  /// Tanıtım kartı olan kurallar (sayılar öğreticide anlatılıyor).
  static const introducedRules = {
    LevelRule.walls,
    LevelRule.tunnel,
    LevelRule.slip,
    LevelRule.curl,
  };

  static bool isTutorial(int levelId) => levelId <= tutorialLevels;

  /// Bu bölümde ilk kez görünen ve kartı olan kural; yoksa `null`.
  static LevelRule? firstAppearanceIn(Level level, List<Level> pack) {
    for (final rule in introducedRules) {
      if (!level.rules.contains(rule)) continue;
      final earlier = pack.any((l) => l.id < level.id && l.rules.contains(rule));
      if (!earlier) return rule;
    }
    return null;
  }
}
