import '../../../level/domain/cell.dart';
import '../../../level/domain/level.dart';
import '../reject_reason.dart';

/// Bir hamlenin değerlendirildiği an: bölüm, şu anki yol ve girilmek istenen hücre.
final class MoveContext {
  const MoveContext({required this.level, required this.path, required this.target});

  final Level level;

  /// Tırtılın şu anki gövdesi; son eleman baştır. Boş olmaz.
  final List<Cell> path;
  final Cell target;

  Cell get head => path.last;

  /// Baştan bir önceki hücre; tırtıl henüz ilk hücredeyse `null`.
  Cell? get previous => path.length < 2 ? null : path[path.length - 2];

  /// `önceki → baş → hedef` düz bir çizgi mi? Baş ilk hücreyse `false`.
  bool get isStraight {
    final p = previous;
    if (p == null) return false;
    return head.row - p.row == target.row - head.row &&
        head.col - p.col == target.col - head.col;
  }

  /// Sıradaki böğürtlenin numarası.
  int get nextNumber => path.where((c) => level.numberAt(c) != null).length + 1;
}

/// Tek bir oyun kuralı (Strategy). Yeni kural = yeni sınıf; diğerleri değişmez.
abstract interface class MoveRule {
  /// Hamle bu kurala uyuyorsa `null`, uymuyorsa nedeni.
  RejectReason? check(MoveContext context);
}
