import '../model/puzzle.dart';

enum ClueKind { number, wall, slip, curl }

/// Amaçlanan çözüm ile çözücünün bulduğu ikinci çözümün ayrıldığı yer.
/// `solution[index - 1] == alternative[index - 1]`, `solution[index] != alternative[index]`.
final class Divergence {
  const Divergence._(this.solution, this.alternative, this.index);

  factory Divergence.between(List<int> solution, List<int> alternative) {
    for (var i = 0; i < solution.length; i++) {
      if (solution[i] != alternative[i]) {
        return Divergence._(solution, alternative, i);
      }
    }
    throw ArgumentError('Çözümler aynı; ayrılma noktası yok.');
  }

  final List<int> solution;
  final List<int> alternative;
  final int index;

  /// İki yolun ayrıldığı hücre (ikisinde de ortak olan son hücre).
  int get branchCell => solution[index - 1];
}

/// Bulmacaya, ikinci çözümü geçersiz kılan tek bir ipucu ekler (Strategy).
abstract interface class ClueStrategy {
  ClueKind get kind;

  /// Yeni bulmacayı döndürür; bu ipucu burada kullanılamıyorsa `null`.
  /// Dönen bulmacada amaçlanan çözüm her zaman geçerli kalır.
  Puzzle? apply(Puzzle puzzle, Divergence divergence);
}
