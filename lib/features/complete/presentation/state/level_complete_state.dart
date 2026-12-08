import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../level/domain/level.dart';

part 'level_complete_state.freezed.dart';

/// "Bölüm tamam" ekranının gösterdiği her şey.
@freezed
abstract class LevelCompleteState with _$LevelCompleteState {
  const factory LevelCompleteState({
    /// Biten bölüm (görseldeki yol bunun çözümü).
    required Level level,

    /// Paketteki son bölüm mü?
    required bool isLast,

    /// Bu bölüm bir kelebek kazandırdı mı?
    required bool earnedButterfly,
    required int butterflies,
    required int gardenSlots,

    /// Kazandırmadıysa sonraki kelebeğe kaç bölüm var.
    required int levelsToNextButterfly,

    /// Bu bölümde yenen yaprak.
    required int leavesGained,
  }) = _LevelCompleteState;
}
