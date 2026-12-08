import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/pebble.dart';

/// Ödül notu: "+1 kelebek · Bahçe 8/12" ya da "+12 🍃".
class RewardChip extends StatelessWidget {
  const RewardChip({super.key, required this.child, this.variantB = true});

  final Widget child;
  final bool variantB;

  static TextStyle get textStyle =>
      GoogleFonts.nunito(fontSize: 15, fontWeight: FontWeight.w900, color: AppColors.ink);

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: ShapeDecoration(
        color: AppColors.paper,
        shape: PebbleShape(variantB: variantB),
        shadows: const [BoxShadow(color: AppColors.paperEdge, offset: Offset(0, 3))],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        child: DefaultTextStyle(style: textStyle, child: child),
      ),
    );
  }
}
