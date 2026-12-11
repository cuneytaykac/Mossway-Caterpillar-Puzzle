import 'dart:math' as math;

import 'species.dart';

/// Bahçedeki bir yuva: ya kazanılmış bir kelebek ya da gelecek bir kelebeğin yeri.
final class GardenSlot {
  const GardenSlot({required this.index, required this.isOpen, required this.unlockLevel});

  /// Bütün bahçeler boyunca kelebeğin sırası (0'dan başlar); renk ve ad buna göre seçilir.
  final int index;

  /// Kelebek kazanıldı mı?
  final bool isOpen;

  /// Bu kelebeği getiren bölüm.
  final int unlockLevel;
}

/// Kelebek bahçesi kuralları: her [levelsPerButterfly] bölümde bir kelebek,
/// her bahçede en fazla [slotsPerGarden] yuva; bahçe dolunca bir sonraki
/// başlar. Toplam yuva sayısı tür sayısı kadardır ([capacity]); son bahçe
/// daha az yuvalı olabilir (66 tür: 5 bahçe × 12 + 6).
final class Garden {
  Garden._({required this.number, required this.filled, required this.slots});

  factory Garden.forButterflies(int butterflies) {
    final total = math.min(capacity, math.max(0, butterflies));
    // Tam dolu bahçe, yeni kelebek gelene kadar ekranda kalır.
    final gardenIndex = total == 0 ? 0 : (total - 1) ~/ slotsPerGarden;
    final first = gardenIndex * slotsPerGarden;
    final filled = total - first;
    final slotCount = math.min(slotsPerGarden, capacity - first);
    return Garden._(
      number: gardenIndex + 1,
      filled: filled,
      slots: [
        for (var i = 0; i < slotCount; i++)
          GardenSlot(
            index: first + i,
            isOpen: i < filled,
            unlockLevel: (first + i + 1) * levelsPerButterfly,
          ),
      ],
    );
  }

  static const slotsPerGarden = 12;
  static const levelsPerButterfly = 3;

  /// Bütün bahçelerdeki toplam yuva: her tür bir kez.
  static int get capacity => Species.values.length;

  /// Kaçıncı bahçe (1'den başlar).
  final int number;

  /// Bu bahçedeki kelebek sayısı.
  final int filled;

  final List<GardenSlot> slots;
}
