import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shapes.dart';
import '../../../../core/widgets/leaf_button.dart';
import '../../../game/presentation/widgets/board_painter.dart';
import '../../../game/presentation/widgets/game_layer_painter.dart';
import '../../../level/domain/level.dart';
import '../rule_demos.dart';

/// Yeni kural kartı (tasarım: Bot-YeniKural): ekranı karartan perde ve
/// ortada kural adı, örnek tarla, açıklama, "Anladım".
class RuleIntroCard extends StatelessWidget {
  const RuleIntroCard({super.key, required this.rule, required this.onDismiss});

  final LevelRule rule;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final demo = RuleDemos.forRule(rule);
    return ColoredBox(
      color: const Color(0x9E1E1208),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 28),
          child: Center(
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 22),
              decoration: const BoxDecoration(
                color: AppColors.paper,
                borderRadius: AppShapes.paperCard,
                boxShadow: [
                  BoxShadow(color: AppColors.paperEdge, offset: Offset(0, 4)),
                  BoxShadow(color: Color(0x2E1E1E14), offset: Offset(0, 10), blurRadius: 20),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: const BoxDecoration(
                      color: AppColors.honey500,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(14),
                        bottomRight: Radius.circular(10),
                        bottomLeft: Radius.circular(14),
                      ),
                    ),
                    child: Text(
                      strings.newRuleLabel.toUpperCase(),
                      style: GoogleFonts.nunito(
                        fontSize: 13,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 13 * 0.06,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    strings.ruleTitle(rule),
                    textAlign: TextAlign.center,
                    style: GoogleFonts.fraunces(fontSize: 30, fontWeight: FontWeight.w900, color: AppColors.ink),
                  ),
                  const SizedBox(height: 12),
                  Semantics(
                    image: true,
                    label: strings.ruleExplain(rule),
                    child: DecoratedBox(
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                        boxShadow: [BoxShadow(color: Color(0x4D140A00), offset: Offset(0, 6), blurRadius: 8)],
                      ),
                      child: SizedBox.square(
                        dimension: 194,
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
                  const SizedBox(height: 12),
                  Text(
                    strings.ruleExplain(rule),
                    textAlign: TextAlign.center,
                    style: GoogleFonts.nunito(
                      fontSize: 16,
                      height: 1.45,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF5C4A36),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: LeafButton(height: 64, label: strings.gotIt, onPressed: onDismiss),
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
