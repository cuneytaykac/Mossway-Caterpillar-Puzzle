import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/theme/mw_colors.dart';
import '../../../../core/theme/mw_text.dart';
import '../../../../core/widgets/mw/mw_button.dart';
import '../../../../core/widgets/mw/mw_chip.dart';
import '../../../../core/widgets/mw/mw_panel.dart';
import '../../../game/presentation/widgets/board_painter.dart';
import '../../../game/presentation/widgets/game_layer_painter.dart';
import '../../../level/domain/level.dart';
import '../rule_demos.dart';

/// Yeni kural kartı: ekranı karartan perde ve ortada kural adı, örnek tarla,
/// açıklama, "Anladım".
class RuleIntroCard extends StatelessWidget {
  const RuleIntroCard({super.key, required this.rule, required this.onDismiss});

  final LevelRule rule;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final demo = RuleDemos.forRule(rule);
    return ColoredBox(
      color: MwColors.forestNight.withValues(alpha: 0.72),
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
            child: MwCard(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
              radius: 30,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  MwChip(label: strings.newRuleLabel, outlined: true),
                  const SizedBox(height: 12),
                  Text(strings.ruleTitle(rule),
                      textAlign: TextAlign.center, style: MwText.display(38, color: MwColors.ink)),
                  const SizedBox(height: 12),
                  Semantics(
                    image: true,
                    label: strings.ruleExplain(rule),
                    child: DecoratedBox(
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(16)),
                        boxShadow: [BoxShadow(color: MwColors.ink, offset: Offset(0, 6))],
                      ),
                      child: SizedBox.square(
                        dimension: 210,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            CustomPaint(painter: BoardPainter(level: demo.level)),
                            CustomPaint(
                              painter: GameLayerPainter(
                                level: demo.level,
                                path: demo.path,
                                hint: const [],
                                rejectMarker: null,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    strings.ruleExplain(rule),
                    textAlign: TextAlign.center,
                    style: MwText.body(15, weight: FontWeight.w600, color: MwColors.ink, height: 1.45),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: MwButton(height: 64, fontSize: 26, label: strings.gotIt, onPressed: onDismiss),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
