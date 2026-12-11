import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/mw_colors.dart';
import '../../../core/theme/mw_text.dart';
import '../../../core/widgets/mw/forest_background.dart';
import '../../../core/widgets/mw/mw_toast.dart';
import '../../level/domain/difficulty_tier.dart';
import '../../level/level_providers.dart';
import '../../tutorial/domain/tutorial_policy.dart';
import '../../tutorial/presentation/seen_rules_view_model.dart';
import '../../tutorial/presentation/widgets/rule_intro_card.dart';
import '../../tutorial/presentation/widgets/tutorial_hand_overlay.dart';
import '../../tutorial/presentation/widgets/tutorial_rules_card.dart';
import '../../tutorial/tutorial_providers.dart';
import '../game_providers.dart';
import 'game_view_model.dart';
import 'state/game_state.dart';
import 'widgets/board_view.dart';
import 'widgets/bottom_note.dart';
import 'widgets/game_controls.dart';
import 'widgets/game_top_bar.dart';

/// Oyun ekranı (tasarım: Bölüm, İpucu, Hatalı hamle, Öğretici, Yeni kural).
class GameScreen extends ConsumerWidget {
  const GameScreen({super.key, required this.levelId});

  final int levelId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pack = ref.watch(levelPackProvider);
    final introRule = ref.watch(ruleIntroProvider(levelId));
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: ForestBackground(
              child: SafeArea(
                child: switch (pack) {
                  AsyncData(:final value)
                      when levelId >= 1 && levelId <= value.length =>
                    _GameBody(
                      levelId: levelId,
                      introducingRule: introRule != null,
                    ),
                  AsyncData() => _Message(
                    text: context.strings.levelNotFound(levelId),
                  ),
                  AsyncError() => _Message(text: context.strings.loadFailed),
                  _ => const Center(
                    child: CircularProgressIndicator(color: MwColors.lime),
                  ),
                },
              ),
            ),
          ),
          // Yeni kuralın ilk göründüğü bölümde, bir kez (tasarım: Bot-YeniKural).
          if (introRule != null)
            Positioned.fill(
              child: RuleIntroCard(
                rule: introRule,
                onDismiss: () => ref
                    .read(seenRulesViewModelProvider.notifier)
                    .markSeen(introRule),
              ),
            ),
        ],
      ),
    );
  }
}

class _GameBody extends ConsumerWidget {
  const _GameBody({required this.levelId, required this.introducingRule});

  final int levelId;

  /// Yeni kural kartı açıksa tabelada "Yeni kural" yazar.
  final bool introducingRule;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = gameViewModelProvider(levelId);
    final state = ref.watch(provider);
    final viewModel = ref.read(provider.notifier);
    final strings = context.strings;
    final isTutorial = TutorialPolicy.isTutorial(levelId);
    final tier = state.level.tier;
    final (label, labelColor) = introducingRule
        ? (strings.newRuleLabel, MwColors.sun)
        : isTutorial
        ? (strings.tutorialLabel, MwColors.lime)
        : (
            strings.difficulty(tier),
            switch (tier) {
              DifficultyTier.easy => MwColors.lime,
              DifficultyTier.medium => MwColors.sun,
              DifficultyTier.hard => MwColors.berry,
            },
          );
    // 1. bölümün ilk hamlelerinde el işareti ve "Parmağını sürükle" notu.
    final showHand =
        levelId == TutorialPolicy.handLevel &&
        state.path.length <= TutorialPolicy.handMoves &&
        !state.isComplete &&
        state.notice == null;
    final handRoute = showHand
        ? [
            state.head,
            ...ref.read(hintFinderProvider).find(state.level, state.path).cells,
          ]
        : const <Never>[];

    // Bölüm bitince kısa bir bekleyişten sonra "Bölüm tamam" ekranına geç.
    ref.listen(provider.select((s) => s.isComplete), (previous, isComplete) {
      if (!isComplete || previous == true) return;
      Future.delayed(const Duration(milliseconds: 700), () {
        if (context.mounted) context.go(AppRoutes.complete(levelId));
      });
    });

    final toast = switch (state.notice) {
      GameNotice.reject => MwToast(
        text: strings.rejectMessage(
          state.lastReject!,
          nextNumber: state.nextNumber,
        ),
        kind: MwToastKind.error,
      ),
      GameNotice.hint => MwToast(
        text: strings.hintNotice,
        kind: MwToastKind.hint,
      ),
      null when showHand => MwToast(text: strings.tutorialDrag),
      null => null,
    };

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GameTopBar(
            levelId: levelId,
            label: label,
            labelColor: labelColor,
            eaten: state.eatenCount,
            total: state.totalCount,
            onBack: () => context.go(AppRoutes.home),
          ),
          const SizedBox(height: 14),
          // Not için yer hep ayrılır: not çıkıp kaybolurken tahta kaymasın.
          // Kayarsa parmağın altındaki kare değişir ve tırtıl yanlışlıkla
          // geri sarılır. Uzun not tahtanın üst kenarına taşabilir.
          SizedBox(
            height: 48,
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.topCenter,
              children: [?toast],
            ),
          ),
          // Tahta kalan alana sığacak kadar büyür (küçük ekranlarda küçülür).
          Expanded(
            child: Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Stack(
                  children: [
                    BoardView(
                      state: state,
                      onCellTouched: viewModel.onCellTouched,
                      onDragEnd: viewModel.onDragEnd,
                    ),
                    if (showHand)
                      Positioned.fill(
                        child: TutorialHandOverlay(
                          gridSize: state.level.size,
                          route: handRoute,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          // İpucu açıkken kural metni gizlenir. Öğretici bölümlerde kural
          // kartı var, butonlar yok.
          if (isTutorial)
            const TutorialRulesCard()
          else ...[
            // Sabit yükseklik: metin değişince tahta yeniden boyutlanmasın.
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: SizedBox(
                height: 40,
                child: _isHintShowing(state)
                    ? null
                    : Text(
                        state.rejectMarker != null
                            ? strings.moveUndone
                            : strings.ruleDescription(state.level.rules),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: MwText.body(
                          14,
                          weight: FontWeight.w600,
                          color: MwColors.softText,
                          height: 1.4,
                        ),
                      ),
              ),
            ),
            GameControls(
              onUndo: state.isComplete ? null : viewModel.undo,
              onRestart: viewModel.restart,
              onHint: state.isComplete ? null : viewModel.showHint,
            ),
          ],
          const SizedBox(height: 12),
          BottomNote(
            text: isTutorial
                ? strings.tutorialProgress(TutorialPolicy.tutorialLevels)
                : _bottomText(strings, state),
          ),
        ],
      ),
    );
  }

  bool _isHintShowing(GameState state) =>
      state.hint.isNotEmpty && state.notice == GameNotice.hint;

  String _bottomText(AppStrings strings, GameState state) {
    final eaten = strings.leavesEaten(state.eatenCount, state.totalCount);
    if (state.rejectMarker != null) return eaten;
    final butterfly = state.levelsToButterfly == 1
        ? strings.butterflyLevel
        : strings.levelsToButterfly(state.levelsToButterfly);
    return '$eaten · $butterfly';
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(text, style: MwText.body(16)),
          TextButton(
            onPressed: () => context.go(AppRoutes.home),
            child: Text(
              context.strings.home,
              style: MwText.body(
                15,
                weight: FontWeight.w800,
                color: MwColors.lime,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
