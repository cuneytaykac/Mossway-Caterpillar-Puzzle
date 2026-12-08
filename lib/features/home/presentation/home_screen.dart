import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/app_info.dart';
import '../../../core/l10n/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/mw_colors.dart';
import '../../../core/theme/mw_text.dart';
import '../../../core/widgets/mw/forest_background.dart';
import '../../../core/widgets/mw/leaf_mark.dart';
import '../../../core/widgets/mw/mini_butterfly.dart';
import '../../../core/widgets/mw/mw_button.dart';
import '../../../core/widgets/mw/mw_icon_button.dart';
import 'home_view_model.dart';
import 'state/home_state.dart';
import 'widgets/level_map.dart';

/// Ana ekran: bölüm haritası, üstte sayaçlar, altta bahçe, Oyna ve ayarlar.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final home = ref.watch(homeViewModelProvider);
    return Scaffold(
      backgroundColor: MwColors.forest,
      body: ForestBackground(
        child: switch (home) {
          AsyncData(:final value) => _HomeBody(state: value),
          AsyncError() => Center(child: Text(context.strings.loadFailed, style: MwText.body(16))),
          _ => const Center(child: CircularProgressIndicator(color: MwColors.lime)),
        },
      ),
    );
  }
}

class _HomeBody extends StatelessWidget {
  const _HomeBody({required this.state});

  final HomeState state;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final caption = state.allDone
        ? strings.allLevelsDone
        : '${strings.level(state.playLevel)} · ${strings.difficulty(state.difficulty)}';
    return Stack(
      children: [
        Positioned.fill(
          child: LevelMap(
            levelCount: state.levelCount,
            currentLevel: state.allDone ? 0 : state.playLevel,
            highestCompleted: state.highestCompleted,
            onOpen: (level) => context.go(AppRoutes.level(level)),
            bottomInset: 230 + MediaQuery.paddingOf(context).bottom,
            topInset: 130 + MediaQuery.paddingOf(context).top,
          ),
        ),
        // Üst sayaçlar
        Positioned(
          left: 16,
          right: 16,
          top: 0,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MwCounter(
                    leading: const LeafMark(size: 28),
                    value: _thousands(state.leavesEaten),
                    semanticLabel: strings.leavesEatenLabel(state.leavesEaten),
                  ),
                  MwCounter(
                    leading: Container(
                      width: 28,
                      height: 28,
                      decoration: const BoxDecoration(color: MwColors.berry, shape: BoxShape.circle),
                    ),
                    value: '${state.totalButterflies}',
                    semanticLabel: strings.butterfliesCount(state.butterflies, state.gardenSlots),
                  ),
                ],
              ),
            ),
          ),
        ),
        // Alt çubuk
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 2, bottom: 14),
                    child: Transform.rotate(
                      angle: -4 * math.pi / 180,
                      child: Text(AppInfo.name, style: MwText.display(30, color: MwColors.lime)),
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      MwIconButton(
                        tooltip: strings.butterflyGarden,
                        size: 60,
                        filled: MwColors.berry,
                        onPressed: () => context.go(AppRoutes.garden),
                        child: const MiniButterfly(upper: MwColors.white, width: 34),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: MwButton(
                          label: strings.play,
                          caption: caption,
                          height: 74,
                          fontSize: 32,
                          onPressed: () => context.go(AppRoutes.level(state.playLevel)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 5),
                        child: MwIconButton(
                          icon: Icons.settings_rounded,
                          tooltip: strings.settings,
                          size: 60,
                          onPressed: () => context.go(AppRoutes.settings),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// 1284 → "1.284"
  static String _thousands(int n) {
    final s = '$n';
    final b = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) b.write('.');
      b.write(s[i]);
    }
    return b.toString();
  }
}
