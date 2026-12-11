import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/theme/mw_colors.dart';
import '../../../core/theme/mw_text.dart';
import '../../../core/widgets/mw/forest_background.dart';
import '../../../core/widgets/mw/mw_icon_button.dart';
import '../../garden/domain/species.dart';
import '../../level/domain/level.dart';
import '../../level/level_providers.dart';
import 'widgets/dev_level_tile.dart';
import 'widgets/dev_progress_panel.dart';
import 'widgets/dev_rule_row.dart';
import 'widgets/dev_section_title.dart';
import 'widgets/dev_species_tile.dart';

/// Test alanı (yalnızca hata ayıklama sürümünde): kural kartları, istenen
/// bölümü oynama, bütün kelebek türleri ve ilerleme ayarı. Metinler yalnızca
/// geliştirici için olduğundan Türkçe ve sabittir.
class DevScreen extends ConsumerWidget {
  const DevScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final levels = ref.watch(levelPackProvider).value ?? const <Level>[];
    return Scaffold(
      backgroundColor: MwColors.forest,
      body: ForestBackground(
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
                sliver: SliverToBoxAdapter(
                  child: Row(
                    children: [
                      MwBackButton(tooltip: 'Ayarlar', onPressed: () => context.go(AppRoutes.settings)),
                      const SizedBox(width: 12),
                      Text('Test alanı', style: MwText.display(30)),
                    ],
                  ),
                ),
              ),
              const SliverPadding(
                padding: EdgeInsets.fromLTRB(16, 18, 16, 0),
                sliver: SliverToBoxAdapter(child: DevProgressPanel()),
              ),
              const DevSectionTitle('Kurallar', 'Kartı gör ya da kuralın ilk bölümünü oyna'),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverList.list(children: [
                  for (final rule in DevRuleRow.rules) DevRuleRow(rule: rule),
                ]),
              ),
              DevSectionTitle('Bölümler', '${levels.length} bölüm · dokun ve oyna'),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverGrid.builder(
                  itemCount: levels.length,
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 64,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                  ),
                  itemBuilder: (context, i) => DevLevelTile(level: levels[i]),
                ),
              ),
              DevSectionTitle('Kelebekler', '${Species.values.length} tür · dokun, kartını aç'),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
                sliver: SliverGrid.builder(
                  itemCount: Species.values.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.82,
                  ),
                  itemBuilder: (context, i) => DevSpeciesTile(index: i),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
