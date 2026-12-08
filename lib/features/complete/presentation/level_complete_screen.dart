import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/cream_button.dart';
import '../../../core/widgets/leaf_button.dart';
import '../../../core/widgets/leaf_counter.dart';
import '../../../core/widgets/meadow_background.dart';
import '../../../core/widgets/wood_plank.dart';
import 'level_complete_view_model.dart';
import 'state/level_complete_state.dart';
import 'widgets/cocoon_scene.dart';
import 'widgets/reward_chip.dart';

/// Bölüm tamam ekranı (tasarım: Bot-Tamam).
class LevelCompleteScreen extends ConsumerWidget {
  const LevelCompleteScreen({super.key, required this.levelId});

  final int levelId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(levelCompleteViewModelProvider(levelId));
    return Scaffold(
      body: MeadowBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
            child: switch (summary) {
              AsyncData(:final value) => _CompleteBody(state: value),
              AsyncError() => Center(
                  child: TextButton(
                    onPressed: () => context.go(AppRoutes.home),
                    child: Text(context.strings.home),
                  ),
                ),
              _ => const Center(child: CircularProgressIndicator(color: AppColors.sage700)),
            },
          ),
        ),
      ),
    );
  }
}

class _CompleteBody extends StatelessWidget {
  const _CompleteBody({required this.state});

  final LevelCompleteState state;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final id = state.level.id;
    final garden = strings.garden(state.butterflies, state.gardenSlots);
    final butterflyText = state.earnedButterfly
        ? '${strings.plusButterfly} · $garden'
        : '${strings.levelsToButterfly(state.levelsToNextButterfly)} · $garden';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 18),
        Center(child: WoodPlank(title: strings.levelComplete(id))),
        const SizedBox(height: 12),
        Text(
          strings.fieldCleared,
          textAlign: TextAlign.center,
          style: GoogleFonts.fraunces(fontSize: 46, fontWeight: FontWeight.w600, color: AppColors.title),
        ),
        const SizedBox(height: 18),
        Center(child: CocoonScene(level: state.level)),
        const SizedBox(height: 18),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(child: RewardChip(child: Text(butterflyText, textAlign: TextAlign.center))),
            const SizedBox(width: 10),
            RewardChip(
              variantB: false,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [Text('+${state.leavesGained}'), const SizedBox(width: 4), const LeafIcon()],
              ),
            ),
          ],
        ),
        const Spacer(),
        LeafButton(
          height: 76,
          label: state.isLast ? strings.home : strings.continueLabel,
          caption: state.isLast ? strings.allLevelsDone : strings.level(id + 1),
          onPressed: () => context.go(state.isLast ? AppRoutes.home : AppRoutes.level(id + 1)),
        ),
        const SizedBox(height: 14),
        CreamButton(
          label: strings.goToGarden,
          onPressed: () => context.go(AppRoutes.garden),
        ),
      ],
    );
  }
}
