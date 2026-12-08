import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_shapes.dart';

/// Kâğıt kart: sayaçlar, notlar, alt sayfalar. Alt kenarda sert gölge.
class PaperCard extends StatelessWidget {
  const PaperCard({
    super.key,
    required this.child,
    this.color = AppColors.paper,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
  });

  final Widget child;
  final Color color;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.paperEdge,
        borderRadius: AppShapes.paperCard,
        boxShadow: [BoxShadow(color: Color(0x262E3326), offset: Offset(0, 4), blurRadius: 10)],
      ),
      padding: const EdgeInsets.only(bottom: 3),
      child: Container(
        padding: padding,
        decoration: BoxDecoration(color: color, borderRadius: AppShapes.paperCard),
        child: child,
      ),
    );
  }
}
