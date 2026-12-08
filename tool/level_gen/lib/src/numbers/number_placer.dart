import 'dart:math';

/// Çözüm yolu üzerinde başlangıç sayılarını seçer.
abstract interface class NumberPlacer {
  /// Dönen liste yol sırasındaki hücrelerdir: ilk eleman yolun başı (1),
  /// son eleman yolun sonu (en büyük sayı), arada [interiorCount] ara sayı.
  List<int> place(List<int> solution, int interiorCount, Random random);
}

/// Ara sayıları yol boyunca yaklaşık eşit aralıklarla, biraz kaydırarak koyar.
final class SpacedNumberPlacer implements NumberPlacer {
  const SpacedNumberPlacer({this.jitter = 0.3});

  /// Bir aralığın en fazla ne kadarı kadar kaydırılabileceği (0–0.5).
  final double jitter;

  @override
  List<int> place(List<int> solution, int interiorCount, Random random) {
    final last = solution.length - 1;
    final gap = last / (interiorCount + 1);
    final indices = <int>{0, last};
    for (var j = 1; j <= interiorCount; j++) {
      final shift = (random.nextDouble() * 2 - 1) * gap * jitter;
      indices.add(max(1, min(last - 1, (j * gap + shift).round())));
    }
    final sorted = indices.toList()..sort();
    return [for (final i in sorted) solution[i]];
  }
}
