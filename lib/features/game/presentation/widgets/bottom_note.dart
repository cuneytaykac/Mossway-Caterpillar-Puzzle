import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/pebble.dart';

/// En alttaki krem not: "Yenen yaprak 22/36 · Kelebeğe 1 bölüm".
class BottomNote extends StatelessWidget {
  const BottomNote({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const ShapeDecoration(
        color: Color(0xEBFFF4DC),
        shape: PebbleShape(variantB: true),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: GoogleFonts.nunito(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.inkMuted),
        ),
      ),
    );
  }
}
