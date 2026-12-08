import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../settings/settings_providers.dart';
import '../../../core/services/sound_service.dart';
import '../../level/domain/cell.dart';
import '../../level/level_providers.dart';
import '../../progress/presentation/progress_view_model.dart';
import '../domain/move_result.dart';
import '../game_providers.dart';
import 'state/game_state.dart';

final gameViewModelProvider =
    NotifierProvider.autoDispose.family<GameViewModel, GameState, int>(
  GameViewModel.new,
);

/// Oyun ekranının ViewModel'i. Alan (değişken) tutmaz: bağımlılıkları `ref`
/// ile alır, kararı domain'e bırakır, sonucu `state`'e yazar.
class GameViewModel extends Notifier<GameState> {
  GameViewModel(this.levelId);

  final int levelId;

  static const _noticeDuration = Duration(seconds: 2);

  @override
  GameState build() {
    final level = ref.watch(levelByIdProvider(levelId));
    return GameState(level: level, path: ref.read(pathEngineProvider).initialPath(level));
  }

  /// Parmak bir hücreye değdi ya da üstünden geçti.
  void onCellTouched(Cell target) {
    if (state.isComplete) return;
    final route = state.path.contains(target)
        ? [target]
        : ref.read(dragRouteProvider).between(state.head, target);
    for (final cell in route) {
      if (!_enter(cell)) break;
    }
  }

  /// Parmak kalktı: aynı hücre için yeniden hata gösterilebilir.
  void onDragEnd() {
    if (state.lastRejectedCell != null) {
      state = state.copyWith(lastRejectedCell: null);
    }
  }

  void undo() {
    if (state.isComplete) return;
    state = state.copyWith(
      path: ref.read(pathEngineProvider).undo(state.path),
      lastRejectedCell: null,
      rejectMarker: null,
    );
  }

  void restart() {
    state = state.copyWith(
      path: ref.read(pathEngineProvider).initialPath(state.level),
      hint: const [],
      isComplete: false,
      lastRejectedCell: null,
      rejectMarker: null,
      notice: null,
    );
  }

  /// Test sürümünde ipucu sınırsız; mağaza sürümünde ödüllü reklama bağlanacak.
  void showHint() {
    if (state.isComplete) return;
    final hint = ref.read(hintFinderProvider).find(state.level, state.path);
    state = state.copyWith(
      path: List.unmodifiable(state.path.sublist(0, hint.keepLength)),
      hint: hint.cells,
      hintsUsed: state.hintsUsed + 1,
      lastRejectedCell: null,
      rejectMarker: null,
      notice: GameNotice.hint,
    );
  }

  /// Hücreye girmeyi dener; tırtıl ilerlediyse `true`.
  bool _enter(Cell cell) {
    final result = ref.read(pathEngineProvider).enter(state.level, state.path, cell);
    final haptics = ref.read(effectiveHapticsProvider);
    final sound = ref.read(effectiveSoundProvider);

    switch (result) {
      case MoveAccepted(:final path, :final ateBerry, :final isComplete):
        final hint = [for (final c in state.hint) if (!path.contains(c)) c];
        state = state.copyWith(
          path: path,
          isComplete: isComplete,
          hint: hint,
          lastRejectedCell: null,
          rejectMarker: null,
          notice: hint.isEmpty || state.notice == GameNotice.reject ? null : state.notice,
        );
        if (isComplete) {
          haptics.success();
          sound.play(SoundEffect.complete);
          ref.read(progressViewModelProvider.notifier).completeLevel(levelId);
        } else {
          if (ateBerry) {
            haptics.berry();
            sound.play(SoundEffect.berry);
          } else {
            haptics.step();
            sound.play(SoundEffect.step);
          }
        }
        return true;

      case MoveTruncated(:final path):
        state = state.copyWith(path: path, lastRejectedCell: null, rejectMarker: null);
        return true;

      case MoveIgnored():
        return true;

      case MoveRejected(:final reason, :final target):
        if (target != state.lastRejectedCell) {
          final count = state.rejectCount + 1;
          state = state.copyWith(
            rejectCount: count,
            lastReject: reason,
            lastRejectedCell: target,
            rejectMarker: target,
            notice: GameNotice.reject,
          );
          haptics.reject();
          sound.play(SoundEffect.reject);
          _clearRejectionLater(count);
        }
        return false;
    }
  }

  /// Hata notu ve halka kısa süre sonra kaybolur (yeni bir hata gelmediyse).
  void _clearRejectionLater(int count) {
    Future<void>.delayed(_noticeDuration, () {
      if (!ref.mounted || state.rejectCount != count) return;
      state = state.copyWith(
        rejectMarker: null,
        notice: state.notice == GameNotice.reject ? null : state.notice,
      );
    });
  }
}
