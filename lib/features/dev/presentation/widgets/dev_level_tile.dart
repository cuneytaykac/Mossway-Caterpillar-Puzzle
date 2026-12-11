import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/mw_colors.dart';
import '../../../../core/theme/mw_text.dart';
import '../../../level/domain/difficulty_tier.dart';
import '../../../level/domain/level.dart';

/// Bölüm karesi: numara, tahta boyu ve kural harfleri (Ç çit, T tünel,
/// K kaygan, V kıvrık). Renk zorluğu gösterir. Dokununca bölüm açılır.
class DevLevelTile extends StatelessWidget {
  const DevLevelTile({super.key, required this.level});

  final Level level;

  static const _letters = {
    LevelRule.walls: 'Ç',
    LevelRule.tunnel: 'T',
    LevelRule.slip: 'K',
    LevelRule.curl: 'V',
  };

  @override
  Widget build(BuildContext context) {
    final color = switch (level.tier) {
      DifficultyTier.easy => MwColors.lime,
      DifficultyTier.medium => MwColors.sun,
      DifficultyTier.hard => MwColors.berry,
    };
    final letters = [
      for (final e in _letters.entries)
        if (level.rules.contains(e.key)) e.value,
    ].join();
    return Semantics(
      button: true,
      label: 'Bölüm ${level.id}',
      excludeSemantics: true,
      child: Material(
        color: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: MwColors.ink, width: 2.5),
        ),
        child: InkWell(
          onTap: () => context.go(AppRoutes.level(level.id)),
          customBorder: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('${level.id}', style: MwText.display(18, color: MwColors.ink)),
              Text('${level.size}×${level.size}${letters.isEmpty ? '' : ' $letters'}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: MwText.body(10, weight: FontWeight.w800, color: MwColors.ink, height: 1.1)),
            ],
          ),
        ),
      ),
    );
  }
}
