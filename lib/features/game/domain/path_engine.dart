import '../../level/domain/cell.dart';
import '../../level/domain/level.dart';
import 'move_result.dart';
import 'move_validator.dart';
import 'rules/move_rule.dart';

/// Tırtılın yolunu yöneten saf oyun mantığı. Durum tutmaz: yolu alır, yeni
/// yolu döndürür. Durumu tutmak ViewModel'in (state) işidir.
final class PathEngine {
  const PathEngine(this.validator);

  final MoveValidator validator;

  /// Bölüm başında tırtıl 1 numaralı böğürtlenin üstündedir.
  List<Cell> initialPath(Level level) => [level.start];

  MoveResult enter(Level level, List<Cell> path, Cell target) {
    if (target == path.last) return const MoveIgnored();

    final index = path.indexOf(target);
    if (index >= 0) return MoveTruncated(path.sublist(0, index + 1));

    final reason = validator.validate(
      MoveContext(level: level, path: path, target: target),
    );
    if (reason != null) return MoveRejected(reason: reason, target: target);

    final next = List<Cell>.unmodifiable([...path, target]);
    return MoveAccepted(
      path: next,
      ateBerry: level.numberAt(target) != null,
      isComplete: next.length == level.cellCount,
    );
  }

  /// Son adımı geri alır; baş hücre (1 numara) kalır.
  List<Cell> undo(List<Cell> path) =>
      path.length <= 1 ? path : List.unmodifiable(path.sublist(0, path.length - 1));
}
