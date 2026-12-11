import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/mw_colors.dart';
import '../../../../core/theme/mw_text.dart';
import '../../../game/presentation/widgets/rule_badge.dart';
import '../../../level/domain/level.dart';
import '../../../tutorial/presentation/widgets/rule_intro_card.dart';

/// Bir kural: rozeti, adı, kartı gösterme ve kuralın ilk bölümünü açma.
class DevRuleRow extends StatelessWidget {
  const DevRuleRow({super.key, required this.rule});

  final LevelRule rule;

  /// Tanıtım kartı olan kurallar ve ilk geldikleri bölüm.
  static const rules = [
    LevelRule.walls,
    LevelRule.tunnel,
    LevelRule.slip,
    LevelRule.curl,
  ];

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
              RuleBadge(rule: rule),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      strings.ruleTitle(rule),
                      style: MwText.body(16, weight: FontWeight.w800),
                    ),
                    Text(
                      '$first. bölümde gelir',
                      style: MwText.body(
                        12,
                        weight: FontWeight.w600,
                        color: MwColors.mossText,
                      ),
                    ),
                  ],
                ),
              ),
              _SmallButton(label: 'Kart', onTap: () => _showCard(context)),
              const SizedBox(width: 6),
              _SmallButton(
                label: 'Oyna',
                filled: true,
                onTap: () => context.go(AppRoutes.level(first)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showCard(BuildContext context) => showGeneralDialog<void>(
    context: context,
    barrierColor: Colors.transparent,
    pageBuilder: (dialogContext, _, x) => RuleIntroCard(
      rule: rule,
      onDismiss: () => Navigator.of(dialogContext).pop(),
    ),
  );
}

class _SmallButton extends StatelessWidget {
  const _SmallButton({
    required this.label,
    required this.onTap,
    this.filled = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) => Material(
    color: filled ? MwColors.sun : MwColors.panel,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
      side: BorderSide(
        color: filled ? MwColors.ink : MwColors.panelLine,
        width: 2.5,
      ),
    ),
    child: InkWell(
      onTap: onTap,
      customBorder: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Text(
          label,
          style: MwText.body(
            14,
            weight: FontWeight.w800,
            color: filled ? MwColors.ink : MwColors.softText,
          ),
        ),
      ),
    ),
  );
}
