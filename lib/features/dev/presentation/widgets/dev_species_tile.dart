import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/mw_colors.dart';
import '../../../../core/theme/mw_text.dart';
import '../../../garden/domain/garden.dart';
import '../../../garden/domain/species.dart';
import '../../../garden/presentation/species_text.dart';
import '../../../garden/presentation/widgets/butterfly_art.dart';
import '../../../garden/presentation/widgets/butterfly_card_sheet.dart';
import '../../../garden/presentation/widgets/species_tint.dart';

/// Albüm sırasındaki [index]. tür: çizim, ad ve kazanıldığı bölüm.
class DevSpeciesTile extends StatelessWidget {
  const DevSpeciesTile({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final species = Species.values[index];
    final earnedAt = (index + 1) * Garden.levelsPerButterfly;
    final name = SpeciesText.name(context, species);
    return Material(
      color: MwColors.cream,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: MwColors.ink, width: 2.5),
      ),
      child: InkWell(
        onTap: () => ButterflyCardSheet.show(context, species: species, earnedAt: earnedAt),
        customBorder: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(6, 8, 6, 6),
          child: Column(
            children: [
              Expanded(
                child: DecoratedBox(
                  decoration: BoxDecoration(color: speciesTint(species), shape: BoxShape.circle),
                  child: Center(child: ButterflyArt(species: species, width: 84, semanticLabel: name)),
                ),
              ),
              const SizedBox(height: 4),
              Text(name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: MwText.body(12, weight: FontWeight.w800, color: MwColors.ink, height: 1.1)),
              Text('${index + 1}. tür · $earnedAt. bölüm',
                  style: MwText.body(10, weight: FontWeight.w600, color: MwColors.creamMuted, height: 1.2)),
            ],
          ),
        ),
      ),
    );
  }
}
