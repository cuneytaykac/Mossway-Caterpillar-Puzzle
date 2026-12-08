import 'package:material_ui/material_ui.dart';

import '../../theme/mw_colors.dart';

/// Orman zemininde koyu, yuvarlak köşeli alan (ayar grupları, koleksiyon).
class MwPanel extends StatelessWidget {
  const MwPanel({super.key, required this.child, this.padding = const EdgeInsets.all(12), this.radius = 24});

  final Widget child;
  final EdgeInsets padding;
  final double radius;

  @override
  Widget build(BuildContext context) => Container(
        padding: padding,
        decoration: BoxDecoration(color: MwColors.forestDeep, borderRadius: BorderRadius.circular(radius)),
        child: child,
      );
}

/// Krem kâğıt kart: kalın kontur, alttan gölge.
class MwCard extends StatelessWidget {
  const MwCard({super.key, required this.child, this.padding = const EdgeInsets.all(18), this.radius = 28});

  final Widget child;
  final EdgeInsets padding;
  final double radius;

  @override
  Widget build(BuildContext context) => Container(
        padding: padding,
        decoration: BoxDecoration(
          color: MwColors.cream,
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: MwColors.ink, width: 3),
          boxShadow: const [BoxShadow(color: MwColors.ink, offset: Offset(0, 7))],
        ),
        child: DefaultTextStyle.merge(style: const TextStyle(color: MwColors.ink), child: child),
      );
}
