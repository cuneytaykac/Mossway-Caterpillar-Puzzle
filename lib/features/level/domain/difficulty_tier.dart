/// Bölümün üçlü içindeki zorluğu: kolay → orta → zor (kelebek bölümü).
/// Değeri bölüm paketinden gelir (JSON `tier` alanı).
enum DifficultyTier {
  easy,
  medium,
  hard;

  /// `tier` alanı olmayan eski paketler için: bölümün üçlü içindeki yeri.
  static DifficultyTier ofPosition(int levelId) => values[(levelId - 1) % 3];
}
