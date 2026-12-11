import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../garden/domain/garden.dart';
import '../../level/domain/level.dart';
import '../../level/level_providers.dart';
import '../../progress/domain/progress.dart';
import '../../progress/presentation/leaf_total_provider.dart';
import '../../progress/presentation/progress_view_model.dart';
import '../../region/domain/region.dart';
import 'state/home_state.dart';

final homeViewModelProvider =
    NotifierProvider<HomeViewModel, AsyncValue<HomeState>>(HomeViewModel.new);

/// Ana ekranın ViewModel'i: ilerleme ve bölüm paketini birleştirir.
/// Alan tutmaz; ikisinden biri değişince state yeniden hesaplanır.
class HomeViewModel extends Notifier<AsyncValue<HomeState>> {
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
    final garden = Garden.forButterflies(progress.butterflies);
    final region = Regions.at(Regions.indexOf(playLevel), levels);
    final locked = _firstLocked(region.index, progress.highestCompleted, levels);
    return HomeState(
      playLevel: playLevel,
      allDone: allDone,
      levelCount: levels.length,
      highestCompleted: progress.highestCompleted,
      totalButterflies: progress.butterflies,
      difficulty: levels[playLevel - 1].tier,
      leavesEaten: ref.watch(leafTotalProvider),
      butterflies: garden.filled,
      gardenSlots: garden.slots.length,
      regionIndex: region.index,
      regionDone: region.completedCount(progress.highestCompleted),
      regionSize: Regions.levelsPerRegion,
      lockedRegion: locked?.index,
      lockedFromLevel: locked?.firstLevel,
      lockedBarrier: locked?.barrier,
      lockedRule: locked?.newRule,
      lockedUnlockedBy: locked?.unlockedBy,
    );
  }

  /// Oynanan bölgeden sonraki ilk kilitli bölge; hepsi açıksa null.
  /// Bölgeler sırayla açıldığı için ilk kapalı olan haritanın kapısıdır.
  Region? _firstLocked(int fromIndex, int highestCompleted, List<Level> levels) {
    for (var index = fromIndex; index <= Regions.count(levels.length); index++) {
      final region = Regions.at(index, levels);
      if (!region.isUnlocked(highestCompleted)) return region;
    }
    return null;
  }
}
