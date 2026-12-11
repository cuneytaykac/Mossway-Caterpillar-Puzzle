import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../level/domain/level.dart';
import '../tutorial_providers.dart';

final seenRulesViewModelProvider =
    AsyncNotifierProvider<SeenRulesViewModel, Set<LevelRule>>(SeenRulesViewModel.new);

/// Tanıtımı gösterilmiş kurallar; "Anladım" denince kaydedilir.
class SeenRulesViewModel extends AsyncNotifier<Set<LevelRule>> {
  @override
  Future<Set<LevelRule>> build() => ref.watch(seenRulesRepositoryProvider).load();

  Future<void> markSeen(LevelRule rule) async {
    final next = {...?state.value, rule};
    state = AsyncData(next);
    await ref.read(seenRulesRepositoryProvider).save(next);
  }

  /// Test alanı için: bütün kural kartları yeniden gösterilsin.
  Future<void> forgetAll() async {
    state = const AsyncData(<LevelRule>{});
    await ref.read(seenRulesRepositoryProvider).save(const <LevelRule>{});
  }
}
