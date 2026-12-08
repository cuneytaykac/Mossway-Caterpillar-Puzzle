import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shapes.dart';

/// Öğretici bölümlerde oyun alanının altındaki "İki kural var" kartı.
class TutorialRulesCard extends StatelessWidget {
  const TutorialRulesCard({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: const BoxDecoration(
        color: AppColors.paper,
        borderRadius: AppShapes.paperCard,
        boxShadow: [
          BoxShadow(color: AppColors.paperEdge, offset: Offset(0, 4)),
          BoxShadow(color: Color(0x2E1E1E14), offset: Offset(0, 10), blurRadius: 20),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            strings.tutorialRulesTitle,
            style: GoogleFonts.fraunces(fontSize: 19, fontWeight: FontWeight.w800, color: AppColors.ink),
          ),
          const SizedBox(height: 8),
          Text(
            '${strings.tutorialRule1}\n${strings.tutorialRule2}',
            style: GoogleFonts.nunito(
              fontSize: 15,
              height: 1.45,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF5C4A36),
            ),
          ),
        ],
      ),
    );
  }
}
