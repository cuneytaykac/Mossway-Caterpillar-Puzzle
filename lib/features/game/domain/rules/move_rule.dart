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

  /// Sıradaki böğürtlenin numarası.
  int get nextNumber => path.where((c) => level.numberAt(c) != null).length + 1;
}

/// Tek bir oyun kuralı (Strategy). Yeni kural = yeni sınıf; diğerleri değişmez.
abstract interface class MoveRule {
  /// Hamle bu kurala uyuyorsa `null`, uymuyorsa nedeni.
  RejectReason? check(MoveContext context);
}
