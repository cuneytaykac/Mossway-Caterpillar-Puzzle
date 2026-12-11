import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../level/domain/cell.dart';
import '../../../level/domain/level.dart';
import '../../domain/reject_reason.dart';

part 'game_state.freezed.dart';

/// Oyun alanının üstündeki notun türü. Metni ekran, seçilen dilde yazar.
enum GameNotice { reject, hint }

/// Oyun ekranının bütün durumu. ViewModel değişken tutmaz; her değişiklik
/// `copyWith` ile yeni bir [GameState] üretir.
@freezed
abstract class GameState with _$GameState {
  const GameState._();

  const factory GameState({
    required Level level,

    /// Tırtılın gövdesi; ilk eleman kuyruk (1 numara), son eleman baş.
    required List<Cell> path,

    /// İpucunda parlayan hücreler.
    @Default(<Cell>[]) List<Cell> hint,
    @Default(false) bool isComplete,
    @Default(0) int hintsUsed,

    /// Her reddedilen hamlede bir artar (titreşim ve notun zamanlaması için).
    @Default(0) int rejectCount,
    RejectReason? lastReject,

    /// Aynı hücre için sürükleme sırasında art arda hata gösterilmesin diye.
    Cell? lastRejectedCell,

    /// Oyun alanında kesik çizgili halka ile gösterilen reddedilmiş hücre.
    Cell? rejectMarker,

    /// Oyun alanının üstündeki not; `null` ise not yok.
    GameNotice? notice,

    /// Tırtıl sürüklenirken tünelden geçti: parmak hâlâ giriş ucunun
    /// yanındadır. Parmak kalkana ya da çıkış ucunun yanına gelene kadar
    /// dokunuşlar yok sayılır (yoksa tırtıl parmağa doğru geri çekilir).
    @Default(false) bool waitForLift,
  }) = _GameState;

  int get eatenCount => path.length;

  int get totalCount => level.cellCount;

  Cell get head => path.last;

  /// Sıradaki böğürtlen; hepsi yendiyse `null`.
  int? get nextNumber {
    final eaten = path.where((c) => level.numberAt(c) != null).length;
    return eaten < level.lastNumber ? eaten + 1 : null;
  }

  /// Bir sonraki kelebeğe kaç bölüm kaldı (bu bölüm dahil).
  int get levelsToButterfly => (3 - level.id % 3) % 3 + 1;
}
