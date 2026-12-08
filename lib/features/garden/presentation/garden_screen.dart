import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_shapes.dart';
import '../../../core/widgets/leaf_button.dart';
import '../../../core/widgets/meadow_background.dart';
import '../../../core/widgets/pebble.dart';
import '../../../core/widgets/wood_plank.dart';
import 'garden_view_model.dart';
import 'state/garden_state.dart';
import 'widgets/garden_slot_view.dart';

/// Kelebek bahçesi (tasarım: Bot-Bahce).
class GardenScreen extends ConsumerWidget {
  const GardenScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final garden = ref.watch(gardenViewModelProvider);
    return Scaffold(
      body: MeadowBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
            child: switch (garden) {
              AsyncData(:final value) => _GardenBody(state: value),
              AsyncError() => Center(child: Text(context.strings.loadFailed)),
              _ => const Center(child: CircularProgressIndicator(color: AppColors.sage700)),
            },
          ),
        ),
      ),
    );
  }
}

class _GardenBody extends StatelessWidget {
  const _GardenBody({required this.state});

  final GardenState state;

  static const _ink = Color(0xFF5C4A36);

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final fill = state.slotCount == 0 ? 0.0 : state.filled / state.slotCount;
    final heading = GoogleFonts.nunito(fontSize: 15, fontWeight: FontWeight.w900, color: AppColors.ink);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 22),
          child: Row(
            children: [
              Pebble(
                face: AppColors.stone300,
                edge: AppColors.stone500,
                width: 48,
                height: 48,
                semanticLabel: strings.backToHome,
                onTap: () => context.go(AppRoutes.home),
                child: const Icon(Icons.chevron_left_rounded, size: 28, color: Color(0xFF2B1E12)),
              ),
              Expanded(child: Center(child: WoodPlank(title: strings.butterflyGarden))),
              const SizedBox(width: 48),
            ],
          ),
        ),
        const SizedBox(height: 18),
        // Durum kartı: kaçıncı bahçe, kaç kelebek, ilerleme.
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: const BoxDecoration(
            color: AppColors.paper,
            borderRadius: AppShapes.paperCard,
            boxShadow: [
              BoxShadow(color: AppColors.paperEdge, offset: Offset(0, 4)),
              BoxShadow(color: Color(0x2E1E1E14), offset: Offset(0, 10), blurRadius: 20),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(child: Text(strings.gardenNumber(state.gardenNumber), style: heading)),
                  Text(strings.butterfliesCount(state.filled, state.slotCount), style: heading),
                ],
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: SizedBox(
                  height: 10,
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
              const SizedBox(height: 6),
              Text(
                strings.gardenRule,
                style: GoogleFonts.nunito(fontSize: 14, fontWeight: FontWeight.w700, color: _ink),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        // 3 sütunlu kelebek ızgarası.
        Expanded(
          child: GridView.builder(
            padding: EdgeInsets.zero,
            itemCount: state.slots.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 10,
              crossAxisSpacing: 8,
              mainAxisExtent: 84,
            ),
            itemBuilder: (context, i) =>
                GardenSlotView(slot: state.slots[i], totalLevels: state.totalLevels),
          ),
        ),
        const SizedBox(height: 12),
        LeafButton(
          height: 66,
          label: strings.keepPlaying,
          onPressed: () => context.go(AppRoutes.level(state.playLevel)),
        ),
      ],
    );
  }
}
