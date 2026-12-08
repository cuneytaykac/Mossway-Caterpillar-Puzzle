import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';

/// İkincil eylem butonu (tasarım: CreamButton), ör. "Bahçeye git".
class CreamButton extends StatelessWidget {
  const CreamButton({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  static const _radius = BorderRadius.only(
    topLeft: Radius.circular(18),
    topRight: Radius.circular(24),
    bottomRight: Radius.circular(16),
    bottomLeft: Radius.circular(22),
  );

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: Container(
        height: 56,
        decoration: const BoxDecoration(
          color: AppColors.paperEdge,
          borderRadius: _radius,
          boxShadow: [BoxShadow(color: Color(0x4D1E1E14), offset: Offset(0, 4))],
        ),
        padding: const EdgeInsets.only(bottom: 4),
        child: Material(
          color: AppColors.paper,
          borderRadius: _radius,
          child: InkWell(
            borderRadius: _radius,
            onTap: onPressed,
            child: Center(
              child: Text(
                label,
                style: GoogleFonts.fraunces(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.ink),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
