import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/app_info.dart';
import '../../../core/l10n/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/leaf_button.dart';
import '../../../core/widgets/meadow_background.dart';
import '../../../core/widgets/pebble.dart';
import 'home_view_model.dart';
import 'state/home_state.dart';
import 'widgets/garden_card.dart';
import 'widgets/hero_caterpillar.dart';
import '../../../core/widgets/leaf_counter.dart';
import 'widgets/rule_teaser.dart';

/// Ana ekran (tasarım: Bot-Ana).
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  /// Oyunun adı henüz belli değil; tasarımdaki yer tutucu.
  static const gameTitle = AppInfo.name;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final home = ref.watch(homeViewModelProvider);
    return Scaffold(
      body: MeadowBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
            child: switch (home) {
              AsyncData(:final value) => _HomeBody(state: value),
              AsyncError() => Center(
                  child: Text(context.strings.loadFailed, style: AppTextStyles.body),
                ),
              _ => const Center(child: CircularProgressIndicator(color: AppColors.sage700)),
            },
          ),
        ),
      ),
    );
  }
}

class _HomeBody extends StatelessWidget {
  const _HomeBody({required this.state});

  final HomeState state;

  void _note(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final teaser = switch ((state.nextRule, state.nextRuleLevel)) {
      (final rule?, final level?) when level == state.playLevel => strings.newRuleNow(rule),
      (final rule?, final level?) => strings.newRuleAt(level, rule),
      _ => null,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Üst çubuk: ayarlar ve yaprak sayacı.
        Padding(
          padding: const EdgeInsets.only(top: 22),
          child: Row(
            children: [
              Pebble(
                face: AppColors.stone300,
                edge: AppColors.stone500,
                width: 48,
                height: 48,
                semanticLabel: strings.settings,
                onTap: () => context.go(AppRoutes.settings),
                child: const Icon(Icons.settings_outlined, size: 22, color: Color(0xFF2B1E12)),
              ),
              const Spacer(),
              LeafCounter(count: state.leavesEaten),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // Görsel, oyun adı ve alt başlık.
        Column(
          children: [
            const HeroCaterpillar(width: 300),
            Transform.translate(
              offset: const Offset(0, -8),
              child: Text(HomeScreen.gameTitle, style: AppTextStyles.titleLarge),
            ),
            Text(
              strings.homeTagline,
              textAlign: TextAlign.center,
              style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w800, color: const Color(0xFF55603F)),
            ),
          ],
        ),
        const SizedBox(height: 18),
        LeafButton(
          height: 80,
          label: state.allDone ? strings.playAgain : strings.play,
          caption: strings.levelWithDifficulty(state.playLevel, state.difficulty),
          onPressed: () => context.go(AppRoutes.level(state.playLevel)),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: GardenCard(
                butterflies: state.butterflies,
                slots: state.gardenSlots,
                onTap: () => context.go(AppRoutes.garden),
              ),
            ),
            const SizedBox(width: 12),
            Pebble(
              face: AppColors.honey500,
              edge: AppColors.honey700,
              width: 84,
              height: 84,
              variantB: true,
              semanticLabel: strings.removeAds,
              onTap: () => _note(context, strings.purchasesInStoreVersion),
              child: Text(
                strings.removeAdsShort,
                textAlign: TextAlign.center,
                style: AppTextStyles.label.copyWith(fontSize: 12, letterSpacing: 0, height: 1.15),
              ),
            ),
          ],
        ),
        const Spacer(),
        if (teaser != null) Center(child: RuleTeaser(text: teaser)),
      ],
    );
  }
}
