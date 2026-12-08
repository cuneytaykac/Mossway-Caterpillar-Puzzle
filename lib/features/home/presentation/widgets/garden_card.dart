import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shapes.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/butterfly_drawing.dart';

/// Kelebek bahçesi kartı: simge, başlık, ilerleme çubuğu ve sayı.
class GardenCard extends StatelessWidget {
  const GardenCard({super.key, required this.butterflies, required this.slots, this.onTap});

  final int butterflies;
  final int slots;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final fill = slots == 0 ? 0.0 : butterflies / slots;
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.paper,
        borderRadius: AppShapes.paperCard,
        boxShadow: [
          BoxShadow(color: AppColors.paperEdge, offset: Offset(0, 4)),
          BoxShadow(color: Color(0x2E1E1E14), offset: Offset(0, 10), blurRadius: 20),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: AppShapes.paperCard,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                const ButterflyIcon(size: 46),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(context.strings.butterflyGarden,
                          style: AppTextStyles.body.copyWith(fontSize: 15, fontWeight: FontWeight.w900)),
                      const SizedBox(height: 5),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(5),
                        child: SizedBox(
                          height: 9,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              const ColoredBox(color: Color(0xFFDED6C2)),
                              FractionallySizedBox(
                                alignment: Alignment.centerLeft,
                                widthFactor: fill > 1 ? 1.0 : fill,
                                child: const ColoredBox(color: AppColors.sage500),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text('$butterflies/$slots',
                          style: AppTextStyles.caption.copyWith(fontSize: 13, color: const Color(0xFF5C4A36))),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
