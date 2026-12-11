import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/theme/mw_colors.dart';
import '../../../../core/theme/mw_text.dart';
import '../../../level/domain/level.dart';
import '../../../game/presentation/widgets/rule_badge.dart';

/// Bariyerin üstündeki tahta tabela: bölgenin adı, varsa yeni kuralın
/// simgesi ve kilidin hangi bölümle açılacağı.
class BarrierSign extends StatelessWidget {
  const BarrierSign({
    super.key,
    required this.regionIndex,
    required this.unlockedBy,
    this.newRule,
  });

  final int regionIndex;
  final int unlockedBy;
  final LevelRule? newRule;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 11, 14, 13),
      decoration: BoxDecoration(
        color: MwColors.boardWood,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: MwColors.ink, width: 4),
        boxShadow: const [BoxShadow(color: MwColors.ink, offset: Offset(0, 6))],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (newRule != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
              decoration: BoxDecoration(
                color: MwColors.sun,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: MwColors.ink, width: 2),
              ),
              child: Text(
                strings.newRuleLabel.toUpperCase(),
                style: MwText.body(11, weight: FontWeight.w800, color: MwColors.ink, height: 1),
              ),
            ),
          const SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  strings.regionName(regionIndex),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: MwText.display(26, color: MwColors.cream),
                ),
              ),
              if (newRule != null) ...[
                const SizedBox(width: 9),
                RuleBadge(rule: newRule!, size: 26),
              ],
            ],
          ),
          const SizedBox(height: 5),
          Text(
            strings.regionLockedHint(unlockedBy),
            textAlign: TextAlign.center,
            style: MwText.body(12, weight: FontWeight.w700, color: MwColors.creamLine, height: 1.2),
          ),
        ],
      ),
    );
  }
}
