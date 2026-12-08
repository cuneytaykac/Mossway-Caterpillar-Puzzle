import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_shapes.dart';
import '../theme/app_text_styles.dart';

/// Ekranın ana eylemi (Oyna, Devam). Ekranda en fazla bir tane olur.
/// Hacim gradyanla değil iki iç kenarla verilir: altta koyu, üstte açık ton.
class LeafButton extends StatelessWidget {
  const LeafButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.caption,
    this.honey = false,
    this.height = 72,
  });

  final String label;
  final String? caption;
  final VoidCallback? onPressed;

  /// Bal rengi (ipucu, reklam, satın alma) ve aynalanmış köşeler.
  final bool honey;

  /// Tasarımda ana ekranın Oyna butonu 80, diğerleri 72.
  final double height;

  @override
  Widget build(BuildContext context) {
    final radius = honey ? AppShapes.honeyButton : AppShapes.leafButton;
    final face = honey ? AppColors.honey500 : AppColors.sage500;
    final edge = honey ? AppColors.honey700 : AppColors.sage700;
    final light = honey ? AppColors.honey300 : AppColors.sage300;

    return Semantics(
      button: true,
      label: label,
      child: Container(
        constraints: BoxConstraints(minHeight: height),
        decoration: BoxDecoration(
          color: edge,
          borderRadius: radius,
          boxShadow: const [
            BoxShadow(color: Color(0x591E2814), offset: Offset(0, 5)),
          ],
        ),
        padding: const EdgeInsets.only(bottom: 6),
        child: Material(
          color: Colors.transparent,
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: radius,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [light, face, face],
                stops: const [0, 0.08, 1],
              ),
            ),
            child: InkWell(
              borderRadius: radius,
              onTap: onPressed,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(label, style: AppTextStyles.button),
                    if (caption != null)
                      Text(
                        caption!,
                        style: AppTextStyles.caption.copyWith(
                          fontWeight: FontWeight.w900,
                          color: const Color(0xFF2E3A1E),
                        ),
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
