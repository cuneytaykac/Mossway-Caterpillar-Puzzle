import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/leaf_counter.dart';
import '../../../../core/widgets/pebble.dart';
import '../../../../core/widgets/wood_plank.dart';

/// Üst çubuk: geri taşı, bölüm tabelası, yaprak sayacı (tasarım: Bot-Bolum).
class GameTopBar extends StatelessWidget {
  const GameTopBar({
    super.key,
    required this.levelId,
    required this.difficulty,
    required this.leaves,
    required this.onBack,
  });

  final int levelId;
  final String difficulty;
  final int leaves;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 22),
      child: Row(
        children: [
          Pebble(
            face: AppColors.stone300,
            edge: AppColors.stone500,
            width: 48,
            height: 48,
            semanticLabel: context.strings.backToHome,
            onTap: onBack,
            child: const Icon(Icons.chevron_left_rounded, size: 28, color: AppColors.ink),
          ),
          Expanded(
            child: Center(child: WoodPlank(title: context.strings.level(levelId), subtitle: difficulty)),
          ),
          LeafCounter(count: leaves),
        ],
      ),
    );
  }
}
