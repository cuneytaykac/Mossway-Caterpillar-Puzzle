import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/mw_colors.dart';
import '../../../../core/theme/mw_text.dart';
import '../../../game/presentation/widgets/board_painter.dart';
import '../../../level/domain/cell.dart';
import '../../../level/domain/level.dart';
import '../../../tutorial/presentation/widgets/rule_intro_card.dart';

/// Bir kural: rozeti, adı, kartı gösterme ve kuralın ilk bölümünü açma.
class DevRuleRow extends StatelessWidget {
  const DevRuleRow({super.key, required this.rule});

  final LevelRule rule;

  /// Tanıtım kartı olan kurallar ve ilk geldikleri bölüm.
  static const rules = [LevelRule.walls, LevelRule.tunnel, LevelRule.slip, LevelRule.curl];

  static const _firstLevel = {
    LevelRule.walls: 21,
    LevelRule.tunnel: 41,
    LevelRule.slip: 81,
    LevelRule.curl: 121,
  };

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final first = _firstLevel[rule]!;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: MwColors.forestDeep,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 10, 10),
          child: Row(
            children: [
              SizedBox.square(dimension: 40, child: CustomPaint(painter: _RuleBadge(rule))),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(strings.ruleTitle(rule), style: MwText.body(16, weight: FontWeight.w800)),
                    Text('$first. bölümde gelir',
                        style: MwText.body(12, weight: FontWeight.w600, color: MwColors.mossText)),
                  ],
                ),
              ),
              _SmallButton(label: 'Kart', onTap: () => _showCard(context)),
              const SizedBox(width: 6),
              _SmallButton(label: 'Oyna', filled: true, onTap: () => context.go(AppRoutes.level(first))),
            ],
          ),
        ),
      ),
    );
  }

  void _showCard(BuildContext context) => showGeneralDialog<void>(
        context: context,
        barrierColor: Colors.transparent,
        pageBuilder: (dialogContext, _, __) => RuleIntroCard(
          rule: rule,
          onDismiss: () => Navigator.of(dialogContext).pop(),
        ),
      );
}

/// Oyundaki rozetin aynısı (çit için küçük bir çit parçası).
class _RuleBadge extends CustomPainter {
  _RuleBadge(this.rule);

  final LevelRule rule;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2;
    final probe = Level(
      id: 0,
      size: 3,
      numbers: const [Cell(0, 0), Cell(2, 2)],
      solution: const [],
      slip: rule == LevelRule.slip ? {const Cell(1, 1)} : const {},
      curl: rule == LevelRule.curl ? {const Cell(1, 1)} : const {},
    );
    if (rule == LevelRule.tunnel) {
      BoardPainter.paintTunnelEnd(canvas, c, r * 0.78, 0);
      return;
    }
    if (rule == LevelRule.walls) {
      final rail = RRect.fromRectAndRadius(
        Rect.fromCenter(center: c, width: r * 1.7, height: r * 0.45),
        Radius.circular(r * 0.22),
      );
      canvas
        ..drawRRect(rail, Paint()..color = MwColors.fence)
        ..drawRRect(
          rail,
          Paint()
            ..color = MwColors.ink
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.5,
        );
      for (final dx in [-r * 0.85, r * 0.85]) {
        canvas
          ..drawCircle(c + Offset(dx, 0), r * 0.3, Paint()..color = MwColors.fencePost)
          ..drawCircle(
            c + Offset(dx, 0),
            r * 0.3,
            Paint()
              ..color = MwColors.ink
              ..style = PaintingStyle.stroke
              ..strokeWidth = 2.5,
          );
      }
      return;
    }
    BoardPainter.paintMarkBadge(canvas, probe, const Cell(1, 1), c, r * 0.9);
  }

  @override
  bool shouldRepaint(_RuleBadge oldDelegate) => oldDelegate.rule != rule;
}

class _SmallButton extends StatelessWidget {
  const _SmallButton({required this.label, required this.onTap, this.filled = false});

  final String label;
  final VoidCallback onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) => Material(
        color: filled ? MwColors.sun : MwColors.panel,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: filled ? MwColors.ink : MwColors.panelLine, width: 2.5),
        ),
        child: InkWell(
          onTap: onTap,
          customBorder: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Text(label,
                style: MwText.body(14, weight: FontWeight.w800, color: filled ? MwColors.ink : MwColors.softText)),
          ),
        ),
      );
}
