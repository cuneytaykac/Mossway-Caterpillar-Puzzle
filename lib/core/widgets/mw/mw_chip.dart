import 'package:material_ui/material_ui.dart';

import '../../theme/mw_colors.dart';
import '../../theme/mw_text.dart';

/// Küçük renkli etiket (ZOR, YENİ, YENİ KURAL...).
class MwChip extends StatelessWidget {
  const MwChip({super.key, required this.label, this.color = MwColors.sun, this.outlined = false, this.angle = 0});

  final String label;
  final Color color;
  final bool outlined;

  /// Derece cinsinden hafif eğim.
  final double angle;

  @override
  Widget build(BuildContext context) => Transform.rotate(
        angle: angle * 3.1415926 / 180,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(9),
            border: outlined ? Border.all(color: MwColors.ink, width: 2.5) : null,
          ),
          child: Text(label.toUpperCase(), style: MwText.chip.copyWith(letterSpacing: 0.8)),
        ),
      );
}
