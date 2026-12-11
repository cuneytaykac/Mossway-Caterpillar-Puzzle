import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../garden/domain/garden.dart';
import '../../level/level_providers.dart';
import '../../progress/domain/progress.dart';
import '../../progress/presentation/progress_view_model.dart';
import 'state/level_complete_state.dart';

final levelCompleteViewModelProvider = NotifierProvider.autoDispose
    .family<LevelCompleteViewModel, AsyncValue<LevelCompleteState>, int>(
  LevelCompleteViewModel.new,
);

/// "Bölüm tamam" ekranının ViewModel'i: biten bölüm ve ilerlemeden özet çıkarır.
class LevelCompleteViewModel extends Notifier<AsyncValue<LevelCompleteState>> {
  LevelCompleteViewModel(this.levelId);

  final int levelId;

  @override
  AsyncValue<LevelCompleteState> build() {
    final levels = ref.watch(levelPackProvider).value;
    final progress = ref.watch(progressViewModelProvider).value;
    if (levels == null || progress == null) return const AsyncLoading();
    if (levelId < 1 || levelId > levels.length) {
      return AsyncError(StateError('Bölüm $levelId yok'), StackTrace.current);
    }
    final level = levels[levelId - 1];
    final earned = Progress.earnsButterfly(levelId);
    final garden = Garden.forButterflies(progress.butterflies);
    return AsyncData(
      LevelCompleteState(
        level: level,
        isLast: levelId >= levels.length,
        earnedButterfly: earned,
        butterflies: garden.filled,
        gardenSlots: garden.slots.length,
        levelsToNextButterfly:
            Progress.levelsPerButterfly - levelId % Progress.levelsPerButterfly,
        leavesGained: level.cellCount,
      ),
    );
  }
}
