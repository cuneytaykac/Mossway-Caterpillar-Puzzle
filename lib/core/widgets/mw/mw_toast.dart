import 'package:material_ui/material_ui.dart';

import '../../theme/mw_colors.dart';
import '../../theme/mw_text.dart';

enum MwToastKind { info, hint, error }

/// Kısa geri bildirim notu; hafif eğik, kalın konturlu.
class MwToast extends StatelessWidget {
  const MwToast({super.key, required this.text, this.kind = MwToastKind.info});

  final String text;
  final MwToastKind kind;

  @override
  Widget build(BuildContext context) {
    final (bg, fg, icon, iconColor) = switch (kind) {
      MwToastKind.info => (MwColors.white, MwColors.ink, Icons.eco_rounded, MwColors.leafGreen),
      MwToastKind.hint => (MwColors.sunLight, MwColors.hintText, Icons.lightbulb_rounded, MwColors.sun),
      MwToastKind.error => (MwColors.errorBg, MwColors.errorText, Icons.error_rounded, MwColors.error),
    };
    return Semantics(
      liveRegion: true,
      child: Transform.rotate(
        angle: -0.0175,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: MwColors.ink, width: 2.5),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 20, color: iconColor),
              const SizedBox(width: 8),
              Flexible(child: Text(text, style: MwText.body(14, weight: FontWeight.w800, color: fg))),
            ],
          ),
        ),
      ),
    );
  }
}
