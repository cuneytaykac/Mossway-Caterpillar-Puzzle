import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';
import '../theme/app_shapes.dart';

/// Üst çubuğun ortasındaki, -1.5° eğik çakılmış ahşap tabela.
class WoodPlank extends StatelessWidget {
  const WoodPlank({super.key, required this.title, this.subtitle});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: -1.5 * math.pi / 180,
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.wood700,
          borderRadius: AppShapes.plank,
          boxShadow: [BoxShadow(color: Color(0x66281A0A), offset: Offset(0, 4))],
        ),
        padding: const EdgeInsets.only(bottom: 5),
        child: Container(
          padding: const EdgeInsets.fromLTRB(22, 6, 22, 3),
          decoration: const BoxDecoration(
            borderRadius: AppShapes.plank,
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.wood300, AppColors.wood500, AppColors.wood500],
              stops: [0, 0.06, 1],
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: GoogleFonts.fraunces(
                  fontSize: 23,
                  height: 1.1,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFFFFF4DC),
                  shadows: const [Shadow(color: AppColors.wood700, offset: Offset(0, 2))],
                ),
              ),
              if (subtitle != null)
                Text(
                  subtitle!.toUpperCase(),
                  style: GoogleFonts.nunito(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 12 * 0.08,
                    color: AppColors.onSoil,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
