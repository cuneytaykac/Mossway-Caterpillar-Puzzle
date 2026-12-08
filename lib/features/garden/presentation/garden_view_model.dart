import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../level/level_providers.dart';
import '../../progress/presentation/progress_view_model.dart';
import '../domain/garden.dart';
import 'state/garden_state.dart';

final gardenViewModelProvider =
    NotifierProvider.autoDispose<GardenViewModel, AsyncValue<GardenState>>(GardenViewModel.new);

/// Kelebek bahçesinin ViewModel'i: ilerlemeden bahçeyi kurar.
class GardenViewModel extends Notifier<AsyncValue<GardenState>> {
  @override
  AsyncValue<GardenState> build() {
    final progress = ref.watch(progressViewModelProvider).value;
    final levels = ref.watch(levelPackProvider).value;
    if (progress == null || levels == null) return const AsyncLoading();
    final garden = Garden.forButterflies(progress.butterflies);
    return AsyncData(
      GardenState(
        gardenNumber: garden.number,
        filled: garden.filled,
        slotCount: Garden.slotsPerGarden,
        slots: garden.slots,
        playLevel: math.min(progress.currentLevel, levels.length),
        totalLevels: levels.length,
      ),
    );
  }
}
