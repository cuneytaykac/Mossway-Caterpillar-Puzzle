import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/theme/mw_colors.dart';
import '../../../../core/theme/mw_text.dart';
import '../../../../core/widgets/mw/mw_chip.dart';
import '../../../../core/widgets/mw/mw_icon_button.dart';

/// Üst çubuk: geri butonu, "Bölüm N" ve etiket (zorluk, öğretici ya da yeni
/// kural), bölümün ilerleme çubuğu ve yenen yaprak sayısı.
class GameTopBar extends StatelessWidget {
  const GameTopBar({
    super.key,
    required this.levelId,
    required this.label,
    required this.labelColor,
    required this.eaten,
    required this.total,
    required this.onBack,
  });

  final int levelId;
  final String label;
  final Color labelColor;
  final int eaten;
  final int total;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    return Row(
      children: [
        MwBackButton(tooltip: strings.backToHome, onPressed: onBack),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(strings.level(levelId),
                        style: MwText.display(28), overflow: TextOverflow.ellipsis, maxLines: 1),
                  ),
                  const SizedBox(width: 8),
                  MwChip(label: label, color: labelColor),
                ],
              ),
              const SizedBox(height: 7),
              Semantics(
                label: strings.leavesEaten(eaten, total),
                excludeSemantics: true,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: SizedBox(
                    height: 10,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        const ColoredBox(color: MwColors.forestDeep),
                        FractionallySizedBox(
                          alignment: Alignment.centerLeft,
                          widthFactor: total == 0 ? 0 : eaten / total,
                          child: const DecoratedBox(
                            decoration: BoxDecoration(
                              color: MwColors.lime,
                              borderRadius: BorderRadius.all(Radius.circular(5)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        ExcludeSemantics(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('$eaten/$total', style: MwText.body(16, weight: FontWeight.w800, color: MwColors.lime, height: 1.1)),
              Text(strings.leavesUnit, style: MwText.body(11, weight: FontWeight.w600, color: MwColors.mossText, height: 1.1)),
            ],
          ),
        ),
      ],
    );
  }
}
