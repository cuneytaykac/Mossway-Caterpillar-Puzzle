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
    if (index >= 0) {
      // Tünel ağzına geri dönülürse tırtıl kütükte kalmaz: öbür uç da kalır.
      var cut = path.sublist(0, index + 1);
      if (level.isPendingTunnelEntry(cut)) cut = path.sublist(0, index + 2);
      return MoveTruncated(List.unmodifiable(cut));
    }

    final reason = validator.validate(
      MoveContext(level: level, path: path, target: target),
    );
    if (reason != null) return MoveRejected(reason: reason, target: target);

    // Tünele komşudan girildi: tırtıl kendiliğinden öbür uçtan çıkar. Tünelin
    // iki ucu hep birlikte yendiğinden öbür uç burada her zaman boştur.
    final exit = level.tunnelPartnerOf(target);
    final next = List<Cell>.unmodifiable([...path, target, if (exit != null) exit]);
    return MoveAccepted(
      path: next,
      ateBerry: level.numberAt(target) != null,
      isComplete: next.length == level.cellCount,
      throughTunnel: exit != null,
    );
  }

  /// Son adımı geri alır; baş hücre (1 numara) kalır. Son adım bir tünel
  /// geçişiyse tünelin iki ucu birlikte geri alınır.
  List<Cell> undo(Level level, List<Cell> path) {
    if (path.length <= 1) return path;
    var back = path.sublist(0, path.length - 1);
    if (level.isPendingTunnelEntry(back)) back = back.sublist(0, back.length - 1);
    return List.unmodifiable(back);
  }
}
