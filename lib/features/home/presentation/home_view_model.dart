import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../garden/domain/garden.dart';
import '../../level/domain/difficulty_tier.dart';
import '../../level/domain/level.dart';
import '../../level/level_providers.dart';
import '../../progress/domain/progress.dart';
import '../../progress/presentation/leaf_total_provider.dart';
import '../../progress/presentation/progress_view_model.dart';
import 'state/home_state.dart';

final homeViewModelProvider =
    NotifierProvider<HomeViewModel, AsyncValue<HomeState>>(HomeViewModel.new);

/// Ana ekranın ViewModel'i: ilerleme ve bölüm paketini birleştirir.
/// Alan tutmaz; ikisinden biri değişince state yeniden hesaplanır.
class HomeViewModel extends Notifier<AsyncValue<HomeState>> {
  /// Ana ekranda tanıtılan kurallar (sayılar zaten ilk bölümden beri var).
  static const _teasedRules = {LevelRule.walls, LevelRule.oneWay};

  @override
  AsyncValue<HomeState> build() {
    final progress = ref.watch(progressViewModelProvider);
    final pack = ref.watch(levelPackProvider);
    if (progress case AsyncError(:final error, :final stackTrace)) {
      return AsyncError(error, stackTrace);
    }
    if (pack case AsyncError(:final error, :final stackTrace)) {
      return AsyncError(error, stackTrace);
    }
    final p = progress.value;
    final levels = pack.value;
    if (p == null || levels == null || levels.isEmpty) return const AsyncLoading();
    return AsyncData(_compose(p, levels));
  }

  HomeState _compose(Progress progress, List<Level> levels) {
    final allDone = progress.currentLevel > levels.length;
    final playLevel = allDone ? levels.length : progress.currentLevel;
    final teaser = _nextNewRule(levels, playLevel);
    final garden = Garden.forButterflies(progress.butterflies);
    return HomeState(
      playLevel: playLevel,
      allDone: allDone,
      levelCount: levels.length,
      highestCompleted: progress.highestCompleted,
      totalButterflies: progress.butterflies,
      difficulty: DifficultyRanking(levels).tierOf(levels[playLevel - 1]),
      leavesEaten: ref.watch(leafTotalProvider),
      butterflies: garden.filled,
      gardenSlots: Garden.slotsPerGarden,
      nextRule: teaser?.rule,
      nextRuleLevel: teaser?.levelId,
    );
  }

  /// Oyuncunun henüz görmediği ilk kural ve geldiği bölüm.
  ({LevelRule rule, int levelId})? _nextNewRule(List<Level> levels, int playLevel) {
    final seen = <LevelRule>{};
    for (final level in levels) {
      final fresh = level.rules.difference(seen).where(_teasedRules.contains);
      if (fresh.isNotEmpty && level.id >= playLevel) {
        return (rule: fresh.first, levelId: level.id);
      }
      seen.addAll(level.rules);
    }
    return null;
  }
}
