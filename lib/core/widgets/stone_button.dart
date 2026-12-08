import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_shapes.dart';
import '../theme/app_text_styles.dart';

/// Çakıl taşı biçimli araç butonu (Geri al, Baştan, İpucu) ya da simge butonu.
class StoneButton extends StatelessWidget {
  const StoneButton({
    super.key,
    required this.icon,
    required this.semanticLabel,
    required this.onPressed,
    this.label,
    this.variantB = false,
    this.honey = false,
  });

  final IconData icon;
  final String semanticLabel;
  final String? label;
  final VoidCallback? onPressed;

  /// Yan yana iki taş aynı biçimi kullanmasın diye ikinci varyant.
  final bool variantB;

  /// İpucu taşı bal rengindedir.
  final bool honey;

  @override
  Widget build(BuildContext context) {
    final size = label == null ? const Size(48, 48) : const Size(96, 68);
    final radius = AppShapes.stone(size, variantB: variantB);
    final face = honey ? AppColors.honey500 : AppColors.stone300;
    final edge = honey ? AppColors.honey700 : AppColors.stone500;

    return Semantics(
      button: true,
      label: semanticLabel,
      child: Container(
        width: size.width,
        height: size.height,
        decoration: BoxDecoration(
          color: edge,
          borderRadius: radius,
          boxShadow: const [
            BoxShadow(color: Color(0x33000000), offset: Offset(0, 3), blurRadius: 6),
          ],
        ),
        padding: const EdgeInsets.only(bottom: 4),
        child: Material(
          color: face,
          borderRadius: radius,
          child: InkWell(
            borderRadius: radius,
            onTap: onPressed,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 22, color: AppColors.ink),
                if (label != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(label!, style: AppTextStyles.caption.copyWith(color: AppColors.ink)),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
