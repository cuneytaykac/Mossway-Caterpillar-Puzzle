import '../../level/domain/level.dart';

/// Oyuncuya tanıtımı gösterilmiş kurallar.
abstract interface class SeenRulesRepository {
  Future<Set<LevelRule>> load();

  Future<void> save(Set<LevelRule> rules);
}
