import 'reject_reason.dart';
import 'rules/basic_rules.dart';
import 'rules/move_rule.dart';

/// Kuralları sırayla çalıştırır, ilk reddi döndürür (Chain of Responsibility).
/// Sıra önemlidir: önce geometri, sonra oyun kuralları; böylece oyuncuya
/// en anlamlı neden gösterilir.
final class MoveValidator {
  const MoveValidator(this.rules);

  const MoveValidator.standard()
      : rules = const [
          InsideBoardRule(),
          AdjacencyRule(),
          NotEatenRule(),
          FenceRule(),
          SlipRule(),
          CurlRule(),
          BerryOrderRule(),
          FinishLastRule(),
        ];

  final List<MoveRule> rules;

  RejectReason? validate(MoveContext context) {
    for (final rule in rules) {
      final reason = rule.check(context);
      if (reason != null) return reason;
    }
    return null;
  }
}
