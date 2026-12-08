import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/mw_colors.dart';
import '../../../core/theme/mw_text.dart';
import '../../../core/widgets/mw/forest_background.dart';
import '../../../core/widgets/mw/mini_butterfly.dart';
import '../../../core/widgets/mw/mw_button.dart';
import '../../../core/widgets/mw/mw_chip.dart';
import '../../../core/widgets/mw/mw_icon_button.dart';
import '../../../core/widgets/mw/mw_panel.dart';
import '../domain/garden.dart';
import '../domain/species.dart';
import 'garden_view_model.dart';
import 'species_text.dart';
import 'state/garden_state.dart';
import 'widgets/butterfly_art.dart';
import 'widgets/butterfly_card_sheet.dart';
import 'widgets/species_tint.dart';

/// Kelebek bahçesi (albüm): son kazanılan tür vitrinde, altta bahçenin 12 yuvası.
class GardenScreen extends ConsumerWidget {
  const GardenScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final garden = ref.watch(gardenViewModelProvider);
    return Scaffold(
      backgroundColor: MwColors.forest,
      body: ForestBackground(
        child: SafeArea(
          child: switch (garden) {
            AsyncData(:final value) => _GardenBody(state: value),
            AsyncError() => Center(child: Text(context.strings.loadFailed, style: MwText.body(16))),
            _ => const Center(child: CircularProgressIndicator(color: MwColors.lime)),
          },
        ),
      ),
    );
  }
}

class _GardenBody extends StatelessWidget {
  const _GardenBody({required this.state});

  final GardenState state;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final open = state.slots.where((s) => s.isOpen).toList();
    final newest = open.isEmpty ? null : open.last;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              MwBackButton(tooltip: strings.backToHome, onPressed: () => context.go(AppRoutes.home)),
              const SizedBox(width: 12),
              Expanded(child: Text(strings.butterflyGarden, style: MwText.display(28), maxLines: 1, overflow: TextOverflow.ellipsis)),
              Semantics(
                label: strings.butterfliesCount(state.filled, state.slotCount),
                excludeSemantics: true,
                child: Text.rich(TextSpan(children: [
                  TextSpan(text: '${state.filled}', style: MwText.display(28, color: MwColors.sun)),
                  TextSpan(text: '/${state.slotCount}', style: MwText.display(16, color: MwColors.mossText)),
                ])),
              ),
            ],
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(top: 8, bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _Showcase(newest: newest, count: open.length),
                  const SizedBox(height: 16),
                  MwPanel(
                    radius: 28,
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(6, 0, 6, 10),
                          child: Row(
                            children: [
                              Text(strings.gardenNumber(state.gardenNumber), style: MwText.display(20)),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(strings.gardenRule,
                                    textAlign: TextAlign.end, style: MwText.body(12, color: MwColors.mossText)),
                              ),
                            ],
                          ),
                        ),
                        GridView.count(
                          crossAxisCount: 4,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.76,
                          children: [
                            for (final slot in state.slots)
                              _SlotBadge(
                                slot: slot,
                                isNext: !slot.isOpen && slot.index == (state.slots.first.index + state.filled),
                                isNewest: slot == newest,
                                showLevel: slot.unlockLevel <= state.totalLevels,
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          MwButton(
            label: strings.keepPlaying,
            height: 62,
            fontSize: 24,
            onPressed: () => context.go(AppRoutes.level(state.playLevel)),
          ),
        ],
      ),
    );
  }
}

/// Vitrin: son kazanılan tür, yavaşça parlayan halka içinde kanat çırpar.
class _Showcase extends StatelessWidget {
  const _Showcase({required this.newest, required this.count});

  final GardenSlot? newest;
  final int count;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final slot = newest;
    final species = slot == null ? null : Species.ofIndex(slot.index);
    return Column(
      children: [
        SizedBox(
          width: 220,
          height: 160,
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              Container(width: 158, height: 158, decoration: const BoxDecoration(color: MwColors.decorLeafLight, shape: BoxShape.circle)),
              Container(
                width: 118,
                height: 118,
                decoration: BoxDecoration(color: MwColors.moss.withValues(alpha: 0.6), shape: BoxShape.circle),
              ),
              if (species != null)
                ButterflyArt(
                  species: species,
                  width: 200,
                  flap: const Duration(milliseconds: 2400),
                  semanticLabel: SpeciesText.name(context, species),
                )
              else
                const MiniButterfly.silhouette(width: 90, color: MwColors.forestDeep),
              if (species != null)
                Positioned(right: -4, top: 8, child: MwChip(label: strings.newBadge, color: MwColors.berry, outlined: true, angle: 8)),
            ],
          ),
        ),
        const SizedBox(height: 6),
        if (species != null) ...[
          Text(SpeciesText.name(context, species),
              textAlign: TextAlign.center, style: MwText.display(34, color: MwColors.sun)),
          const SizedBox(height: 4),
          Text(species.latin,
              style: MwText.body(14, weight: FontWeight.w500, color: MwColors.lime).copyWith(fontStyle: FontStyle.italic)),
          const SizedBox(height: 6),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 300),
            child: Text(SpeciesText.fact(context, species),
                textAlign: TextAlign.center, style: MwText.body(15, weight: FontWeight.w600, color: MwColors.softText, height: 1.4)),
          ),
          const SizedBox(height: 10),
          ExcludeSemantics(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < math.min(count, 12); i++)
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: i == count - 1 ? 18 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == count - 1 ? MwColors.sun : MwColors.moss,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
              ],
            ),
          ),
        ] else
          Text(strings.gardenRule, textAlign: TextAlign.center, style: MwText.body(15, color: MwColors.softText)),
      ],
    );
  }
}

class _SlotBadge extends StatelessWidget {
  const _SlotBadge({required this.slot, required this.isNext, required this.isNewest, required this.showLevel});

  final GardenSlot slot;
  final bool isNext;
  final bool isNewest;
  final bool showLevel;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    if (slot.isOpen) {
      final species = Species.ofIndex(slot.index);
      final name = SpeciesText.name(context, species);
      return Semantics(
        button: true,
        label: name,
        excludeSemantics: true,
        child: GestureDetector(
          onTap: () => ButterflyCardSheet.show(context, species: species, earnedAt: slot.unlockLevel),
          child: Column(
            children: [
              Container(
                width: 68,
                height: 68,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: speciesTint(species),
                  shape: BoxShape.circle,
                  border: Border.all(color: MwColors.ink, width: 3),
                  boxShadow: [
                    if (isNewest) const BoxShadow(color: MwColors.sun, spreadRadius: 4),
                    BoxShadow(color: MwColors.ink, offset: const Offset(0, 5), spreadRadius: isNewest ? 4 : 0),
                  ],
                ),
                child: ButterflyArt(species: species, width: 54),
              ),
              const SizedBox(height: 6),
              Text(name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: MwText.body(12, weight: FontWeight.w800, height: 1.1)),
            ],
          ),
        ),
      );
    }
    final label = isNext ? strings.nextSlot : (showLevel ? strings.level(slot.unlockLevel) : '');
    return Semantics(
      label: strings.lockedSlot(slot.unlockLevel),
      excludeSemantics: true,
      child: Column(
        children: [
          Container(
            width: 68,
            height: 68,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: MwColors.panel,
              shape: BoxShape.circle,
              border: isNext ? Border.all(color: MwColors.sun, width: 3) : null,
            ),
            child: MiniButterfly.silhouette(width: 38, color: isNext ? MwColors.moss : const Color(0xFF1E5A44)),
          ),
          const SizedBox(height: 6),
          Text(label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: MwText.body(12,
                  weight: isNext ? FontWeight.w800 : FontWeight.w700, color: isNext ? MwColors.sun : MwColors.mossText, height: 1.1)),
        ],
      ),
    );
  }
}
