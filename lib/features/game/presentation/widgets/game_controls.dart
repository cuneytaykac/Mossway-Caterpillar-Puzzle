import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/theme/mw_colors.dart';
import '../../../../core/theme/mw_text.dart';

/// Geri al, İpucu (sarı, ortada) ve Baştan.
class GameControls extends StatelessWidget {
  const GameControls({
    super.key,
    required this.onUndo,
    required this.onRestart,
    required this.onHint,
  });

  final VoidCallback? onUndo;
  final VoidCallback? onRestart;
  final VoidCallback? onHint;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    return Row(
      children: [
        Expanded(flex: 10, child: _Side(icon: Icons.undo_rounded, label: strings.undo, hint: strings.undoHint, onTap: onUndo)),
        const SizedBox(width: 12),
        Expanded(
          flex: 13,
          child: Semantics(
            button: true,
            label: strings.hint,
            hint: strings.hintHint,
            excludeSemantics: true,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: const [BoxShadow(color: MwColors.ink, offset: Offset(0, 6))],
                ),
                child: Material(
                  color: MwColors.sun,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(22),
                    side: const BorderSide(color: MwColors.ink, width: 3),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: onHint,
                    child: SizedBox(
                      height: 60,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.lightbulb_rounded, color: MwColors.ink, size: 22),
                          const SizedBox(width: 8),
                          Text(strings.hint, style: MwText.display(22, color: MwColors.ink)),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
            flex: 10,
            child: _Side(icon: Icons.refresh_rounded, label: strings.restart, hint: strings.restartHint, onTap: onRestart)),
      ],
    );
  }
}

class _Side extends StatelessWidget {
  const _Side({required this.icon, required this.label, required this.hint, required this.onTap});

  final IconData icon;
  final String label;
  final String hint;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        label: label,
        hint: hint,
        excludeSemantics: true,
        child: Material(
          color: MwColors.forestDeep,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
            side: const BorderSide(color: MwColors.moss, width: 3),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: SizedBox(
              height: 66,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, color: MwColors.lime, size: 22),
                  const SizedBox(height: 4),
                  Text(label, style: MwText.body(14, weight: FontWeight.w800, color: MwColors.lime, height: 1)),
                ],
              ),
            ),
          ),
        ),
      );
}
