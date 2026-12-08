import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/soil_background.dart';
import '../../../core/widgets/toast_note.dart';
import '../../level/level_providers.dart';
import '../../progress/presentation/leaf_total_provider.dart';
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

/// Oyun ekranı (tasarım: Bot-Bolum, Bot-Hata, Bot-Ipucu).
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
            child: SoilBackground(
              child: SafeArea(
                child: switch (pack) {
                  AsyncData(:final value) when levelId >= 1 && levelId <= value.length =>
                    _GameBody(levelId: levelId, introducingRule: introRule != null),
                  AsyncData() => _Message(text: context.strings.levelNotFound(levelId)),
                  AsyncError() => _Message(text: context.strings.loadFailed),
                  _ => const Center(child: CircularProgressIndicator(color: AppColors.onSoil)),
                },
              ),
            ),
          ),
          // Yeni kuralın ilk göründüğü bölümde, bir kez (tasarım: Bot-YeniKural).
          if (introRule != null)
            Positioned.fill(
              child: RuleIntroCard(
                rule: introRule,
                onDismiss: () => ref.read(seenRulesViewModelProvider.notifier).markSeen(introRule),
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
    final plankLabel = introducingRule
        ? strings.newRuleLabel
        : isTutorial
            ? strings.tutorialLabel
            : strings.difficulty(ref.watch(difficultyRankingProvider).tierOf(state.level));
    // 1. bölümün ilk hamlelerinde el işareti ve "Parmağını sürükle" notu.
    final showHand = levelId == TutorialPolicy.handLevel &&
        state.path.length <= TutorialPolicy.handMoves &&
        !state.isComplete &&
        state.notice == null;
    final handRoute = showHand
        ? [state.head, ...ref.read(hintFinderProvider).find(state.level, state.path).cells]
        : const <Never>[];
    final leaves = ref.watch(leafTotalProvider);

    // Bölüm bitince kısa bir bekleyişten sonra "Bölüm tamam" ekranına geç.
    ref.listen(provider.select((s) => s.isComplete), (previous, isComplete) {
      if (!isComplete || previous == true) return;
      Future.delayed(const Duration(milliseconds: 700), () {
        if (context.mounted) context.go(AppRoutes.complete(levelId));
      });
    });

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GameTopBar(
            levelId: levelId,
            difficulty: plankLabel,
            leaves: leaves,
            onBack: () => context.go(AppRoutes.home),
          ),
          if (state.notice != null) ...[
            const SizedBox(height: 12),
            Center(
              child: ToastNote(
                text: _noticeText(strings, state),
                isError: state.notice == GameNotice.reject,
              ),
            ),
            const SizedBox(height: 12),
          ] else if (showHand) ...[
            const SizedBox(height: 12),
            Center(child: ToastNote(text: strings.tutorialDrag)),
            const SizedBox(height: 12),
          ] else
            const SizedBox(height: 18),
          Center(
            child: LayoutBuilder(
              builder: (context, constraints) => SizedBox(
                // Tasarımda oyun alanı 320, içerik genişliği 350.
                width: constraints.maxWidth * 320 / 350,
                child: Stack(
                  children: [
                    BoardView(
                      state: state,
                      onCellTouched: viewModel.onCellTouched,
                      onDragEnd: viewModel.onDragEnd,
                    ),
                    if (showHand)
                      Positioned.fill(
                        child: TutorialHandOverlay(gridSize: state.level.size, route: handRoute),
                      ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          // İpucu açıkken açıklama gizlenir, butonlar oyun alanının altına gelir
          // (tasarım: Bot-Ipucu).
          // Öğretici bölümlerde kural kartı; butonlar yok (tasarım: Bot-Ogretici).
          if (isTutorial)
            const TutorialRulesCard()
          else if (!_isHintShowing(state)) ...[
            Text(
              state.rejectMarker != null
                    ? strings.moveUndone
                  : strings.ruleDescription(state.level.rules),
              textAlign: TextAlign.center,
              style: GoogleFonts.nunito(
                fontSize: 16,
                height: 1.45,
                fontWeight: FontWeight.w700,
                color: AppColors.onSoil,
              ),
            ),
            const SizedBox(height: 18),
          ],
          if (!isTutorial)
            GameControls(
              onUndo: state.isComplete ? null : viewModel.undo,
              onRestart: viewModel.restart,
              onHint: state.isComplete ? null : viewModel.showHint,
            ),
          const Spacer(),
          Center(
            child: BottomNote(
              text: isTutorial
                  ? strings.tutorialProgress(TutorialPolicy.tutorialLevels)
                  : _bottomText(strings, state),
            ),
          ),
        ],
      ),
    );
  }

  bool _isHintShowing(GameState state) =>
      state.hint.isNotEmpty && state.notice == GameNotice.hint;

  String _noticeText(AppStrings strings, GameState state) => switch (state.notice) {
        GameNotice.reject => strings.rejectMessage(
            state.lastReject!,
            nextNumber: state.nextNumber,
          ),
        GameNotice.hint || null => strings.hintNotice,
      };

  String _bottomText(AppStrings strings, GameState state) {
    final eaten = strings.leavesEaten(state.eatenCount, state.totalCount);
    if (state.rejectMarker != null) return eaten;
    return '$eaten · ${strings.levelsToButterfly(state.levelsToButterfly)}';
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
          Text(text, style: GoogleFonts.nunito(fontSize: 16, color: AppColors.onSoil)),
          TextButton(
            onPressed: () => context.go(AppRoutes.home),
            child: Text(context.strings.home, style: GoogleFonts.nunito(fontWeight: FontWeight.w800, color: AppColors.onSoil)),
          ),
        ],
      ),
    );
  }
}
