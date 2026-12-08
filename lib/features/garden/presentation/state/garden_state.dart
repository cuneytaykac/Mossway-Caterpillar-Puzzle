import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/garden.dart';

part 'garden_state.freezed.dart';

/// Kelebek bahçesi ekranının durumu.
@freezed
abstract class GardenState with _$GardenState {
  const factory GardenState({
    required int gardenNumber,
    required int filled,
    required int slotCount,
    required List<GardenSlot> slots,

    /// "Oynamaya devam" butonunun açacağı bölüm.
    required int playLevel,

    /// Paketteki bölüm sayısı; daha sonraki bölümlerin yuvalarında etiket gösterilmez.
    required int totalLevels,
  }) = _GardenState;
}
