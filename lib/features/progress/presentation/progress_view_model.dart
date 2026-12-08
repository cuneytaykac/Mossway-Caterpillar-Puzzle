import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/progress.dart';
import '../progress_providers.dart';

final progressViewModelProvider =
    AsyncNotifierProvider<ProgressViewModel, Progress>(ProgressViewModel.new);

/// Uygulama boyunca yaşayan ilerleme durumu.
class ProgressViewModel extends AsyncNotifier<Progress> {
  @override
  Future<Progress> build() => ref.watch(progressRepositoryProvider).load();

  Future<void> completeLevel(int levelId) async {
    final current = state.value ?? const Progress();
    final next = current.completing(levelId);
    if (identical(next, current)) return;
    state = AsyncData(next);
    await ref.read(progressRepositoryProvider).save(next);
  }
}
