import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../level/domain/difficulty_tier.dart';
import '../../../level/domain/level.dart';
import '../../../region/domain/barrier_kind.dart';

part 'home_state.freezed.dart';

/// Ana ekranın gösterdiği her şey; ViewModel bunu ilerleme ve bölüm
/// paketinden hesaplar.
@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    /// Oyna butonunun açacağı bölüm.
    required int playLevel,

    /// Bütün bölümler bitti mi?
    required bool allDone,

    /// Oyna butonunun açacağı bölümün zorluğu.
    required DifficultyTier difficulty,

    /// Bitirilen bölümlerde yenen toplam yaprak.
    required int leavesEaten,

    /// Paketteki bölüm sayısı (haritanın uzunluğu).
    required int levelCount,

    /// Bitirilen en yüksek bölüm.
    required int highestCompleted,

    /// Şimdiye kadar kazanılan bütün kelebekler.
    required int totalButterflies,

    /// Bahçedeki kelebek sayısı ve bahçenin kapasitesi.
    required int butterflies,
    required int gardenSlots,

    /// Oynanacak bölümün bölgesi ve o bölgede bitirilen bölüm sayısı.
    required int regionIndex,
    required int regionDone,

    /// Bir bölgedeki bölüm sayısı (ilerleme noktaları bu kadar).
    required int regionSize,

    /// Haritadaki ilk kilitli bölge; hepsi açıksa null.
    int? lockedRegion,

    /// Kilitli bölgenin ilk bölümü: bu bölümden sonrası haritada koyu.
    int? lockedFromLevel,

    /// Kilidi kapatan engel ve kilitli bölgenin yeni kuralı.
    BarrierKind? lockedBarrier,
    LevelRule? lockedRule,

    /// Kilidi açacak bölüm.
    int? lockedUnlockedBy,
  }) = _HomeState;
}
