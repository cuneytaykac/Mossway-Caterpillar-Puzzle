import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../level/domain/difficulty_tier.dart';
import '../../../level/domain/level.dart';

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

    /// Oyuncunun henüz görmediği sıradaki kural ve geldiği bölüm.
    LevelRule? nextRule,
    int? nextRuleLevel,
  }) = _HomeState;
}
