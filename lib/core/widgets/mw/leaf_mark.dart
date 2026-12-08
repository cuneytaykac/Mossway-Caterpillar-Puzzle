import 'package:material_ui/material_ui.dart';

import '../../theme/mw_colors.dart';

/// Sayaçlarda kullanılan küçük yaprak işareti (iki köşesi yuvarlak kare).
class LeafMark extends StatelessWidget {
  const LeafMark({super.key, this.size = 26, this.color = MwColors.lime, this.outlined = false});

  final double size;
  final Color color;
  final bool outlined;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color,
          border: outlined ? Border.all(color: MwColors.ink, width: 2.5) : null,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(size / 2),
            bottomRight: Radius.circular(size / 2),
          ),
        ),
      );
}

/// Orman zemininde koyu hap biçimli sayaç (yaprak, kelebek).
class MwCounter extends StatelessWidget {
  const MwCounter({super.key, required this.leading, required this.value, required this.semanticLabel});

  final Widget leading;
  final String value;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) => Semantics(
        label: semanticLabel,
        excludeSemantics: true,
        child: Container(
          height: 40,
          padding: const EdgeInsets.only(left: 6, right: 14),
          decoration: BoxDecoration(color: MwColors.forestDeep, borderRadius: BorderRadius.circular(20)),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              leading,
              const SizedBox(width: 8),
              Text(value,
                  style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 17, color: MwColors.white)),
            ],
          ),
        ),
      );
}
