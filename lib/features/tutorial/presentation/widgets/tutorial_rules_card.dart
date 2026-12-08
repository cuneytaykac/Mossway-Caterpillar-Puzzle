import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/theme/mw_colors.dart';
import '../../../../core/theme/mw_text.dart';
import '../../../../core/widgets/mw/mw_panel.dart';

/// Öğretici bölümlerde oyun alanının altındaki "İki kural var" kartı.
class TutorialRulesCard extends StatelessWidget {
  const TutorialRulesCard({super.key});

  /// Çevirilerdeki "1. " önekini kaldırır; numara rozette gösterilir.
  static String _withoutNumber(String rule) => rule.replaceFirst(RegExp(r'^\d+\.\s*'), '');

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    return MwCard(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      radius: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(strings.tutorialRulesTitle, style: MwText.display(22, color: MwColors.ink)),
          const SizedBox(height: 4),
          _Rule(number: 1, color: MwColors.berry, text: _withoutNumber(strings.tutorialRule1)),
          _Rule(number: 2, color: MwColors.leafGreen, text: _withoutNumber(strings.tutorialRule2)),
        ],
      ),
    );
  }
}

class _Rule extends StatelessWidget {
  const _Rule({required this.number, required this.color, required this.text});

  final int number;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 26,
              height: 26,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(color: MwColors.ink, width: 2.5),
              ),
              child: Text('$number',
                  style: MwText.body(13, weight: FontWeight.w800, color: number == 1 ? MwColors.white : MwColors.ink, height: 1)),
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(text, style: MwText.body(14, weight: FontWeight.w600, color: MwColors.ink, height: 1.4))),
          ],
        ),
      );
}
