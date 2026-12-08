import 'package:material_ui/material_ui.dart';

import '../../theme/mw_colors.dart';
import '../../theme/mw_text.dart';

/// Kalın konturlu, alttan gölgeli "çıkartma" buton. Ekranın ana eylemi.
class MwButton extends StatelessWidget {
  const MwButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.caption,
    this.color = MwColors.sun,
    this.height = 72,
    this.fontSize = 30,
    this.icon,
  });

  final String label;
  final String? caption;
  final VoidCallback? onPressed;
  final Color color;
  final double height;
  final double fontSize;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(height / 3);
    return Semantics(
      button: true,
      label: caption == null ? label : '$label, $caption',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 7),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: radius,
            boxShadow: const [BoxShadow(color: MwColors.ink, offset: Offset(0, 7))],
          ),
          child: Material(
            color: color,
            shape: RoundedRectangleBorder(
              borderRadius: radius,
              side: const BorderSide(color: MwColors.ink, width: 3),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onPressed,
              child: SizedBox(
                height: height - 7,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (icon != null) ...[icon!, const SizedBox(width: 10)],
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(label.toUpperCase(),
                            style: MwText.display(fontSize, color: MwColors.ink).copyWith(letterSpacing: 1)),
                        if (caption != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 3),
                            child: Text(caption!, style: MwText.chip),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
