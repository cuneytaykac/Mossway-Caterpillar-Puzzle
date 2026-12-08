import 'package:material_ui/material_ui.dart';

import '../../theme/mw_colors.dart';

/// Açık/kapalı anahtar: yeşil zemin, beyaz düğme, kalın kontur.
class MwToggle extends StatelessWidget {
  const MwToggle({super.key, required this.value, required this.onChanged, required this.label});

  final bool value;
  final ValueChanged<bool> onChanged;
  final String label;

  @override
  Widget build(BuildContext context) => Semantics(
        toggled: value,
        label: label,
        button: true,
        excludeSemantics: true,
        child: GestureDetector(
          onTap: () => onChanged(!value),
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 58,
              height: 34,
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: value ? MwColors.leafGreen : MwColors.panel,
                borderRadius: BorderRadius.circular(17),
                border: Border.all(color: MwColors.ink, width: 3),
              ),
              child: AnimatedAlign(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOutBack,
                alignment: value ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: MwColors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: MwColors.ink, width: 2.5),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
}
