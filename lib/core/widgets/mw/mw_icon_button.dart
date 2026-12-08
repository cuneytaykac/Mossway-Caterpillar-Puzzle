import 'package:material_ui/material_ui.dart';

import '../../theme/mw_colors.dart';

/// Kare yuvarlatılmış ikon butonu. [filled] null ise koyu orman stili
/// (koyu zemin, yosun kontur); değilse renkli, mürekkep konturlu ve gölgeli.
class MwIconButton extends StatelessWidget {
  const MwIconButton({
    super.key,
    this.icon,
    this.child,
    required this.tooltip,
    required this.onPressed,
    this.size = 48,
    this.filled,
  });

  final IconData? icon;

  /// [icon] yerine özel çizim.
  final Widget? child;
  final String tooltip;
  final VoidCallback? onPressed;
  final double size;
  final Color? filled;

  @override
  Widget build(BuildContext context) {
    final dark = filled == null;
    final radius = BorderRadius.circular(size / 3);
    return Semantics(
      button: true,
      label: tooltip,
      excludeSemantics: true,
      child: Padding(
        padding: EdgeInsets.only(bottom: dark ? 0 : 5),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: radius,
            boxShadow: dark ? null : const [BoxShadow(color: MwColors.ink, offset: Offset(0, 5))],
          ),
          child: Material(
            color: filled ?? MwColors.forestDeep,
            shape: RoundedRectangleBorder(
              borderRadius: radius,
              side: BorderSide(color: dark ? MwColors.moss : MwColors.ink, width: 3),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onPressed,
              child: SizedBox.square(
                dimension: size,
                child: Center(child: child ?? Icon(icon, size: size * 0.5, color: dark ? MwColors.lime : MwColors.ink)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Önceki ekrana (yoksa [fallback] yoluna) dönen geri butonu.
class MwBackButton extends StatelessWidget {
  const MwBackButton({super.key, required this.tooltip, required this.onPressed});

  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => MwIconButton(
        icon: Icons.chevron_left_rounded,
        tooltip: tooltip,
        onPressed: onPressed,
      );
}
