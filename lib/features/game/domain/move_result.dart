import '../../level/domain/cell.dart';
import 'reject_reason.dart';

/// Bir hücreye girme denemesinin sonucu. `switch` her durumu ele almaya zorlar.
sealed class MoveResult {
  const MoveResult();
}

/// Tırtıl yeni hücreye geçti.
final class MoveAccepted extends MoveResult {
  const MoveAccepted({
    required this.path,
    required this.ateBerry,
    required this.isComplete,
    this.throughTunnel = false,
  });

  final List<Cell> path;

  /// Tırtıl bir tünele girip öbür uçtan çıktı (yola iki hücre eklendi).
  final bool throughTunnel;
  final bool ateBerry;
  final bool isComplete;
}

/// Oyuncu gövdenin eski bir hücresine dokundu; yol oraya kadar kısaldı.
final class MoveTruncated extends MoveResult {
  const MoveTruncated(this.path);

  final List<Cell> path;
}

/// Hedef zaten baş; bir şey değişmedi.
final class MoveIgnored extends MoveResult {
  const MoveIgnored();
}

final class MoveRejected extends MoveResult {
  const MoveRejected({required this.reason, required this.target});

  final RejectReason reason;
  final Cell target;
}
