import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/theme/mw_colors.dart';
import '../../../../core/theme/mw_text.dart';
import '../../../../core/widgets/mw/mw_sheet.dart';
import '../../domain/species.dart';
import '../species_text.dart';
import 'butterfly_art.dart';
import 'species_tint.dart';

/// Albümde bir kelebeğe dokununca açılan bilgi kartı.
class ButterflyCardSheet extends StatelessWidget {
  const ButterflyCardSheet({super.key, required this.species, required this.earnedAt});

  final Species species;
  final int earnedAt;

  static Future<void> show(BuildContext context, {required Species species, required int earnedAt}) =>
      MwSheet.show<void>(context, builder: (_) => ButterflyCardSheet(species: species, earnedAt: earnedAt));

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final name = SpeciesText.name(context, species);
    return MwSheet(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: Semantics(
                button: true,
                label: strings.close,
                excludeSemantics: true,
                child: Material(
                  color: const Color(0xFFF1E4C0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: const BorderSide(color: MwColors.ink, width: 2.5),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => Navigator.of(context).pop(),
                    child: const SizedBox.square(
                      dimension: 40,
                      child: Icon(Icons.close_rounded, color: MwColors.ink, size: 20),
                    ),
                  ),
                ),
              ),
            ),
            Center(
              child: SizedBox(
                width: 220,
                height: 150,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 150,
                      height: 150,
                      decoration: BoxDecoration(color: speciesTint(species), shape: BoxShape.circle),
                    ),
                    ButterflyArt(
                      species: species,
                      width: 210,
                      flap: const Duration(milliseconds: 1800),
                      semanticLabel: name,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(name, textAlign: TextAlign.center, style: MwText.display(32, color: MwColors.ink)),
            const SizedBox(height: 4),
            Text(species.latin,
                textAlign: TextAlign.center,
                style: MwText.body(14, weight: FontWeight.w500, color: MwColors.creamMuted).copyWith(fontStyle: FontStyle.italic)),
            const SizedBox(height: 12),
            _Fact(icon: Icons.straighten_rounded, title: strings.wingspan, value: species.wingspan),
            _Fact(icon: Icons.place_outlined, title: strings.habitat, value: SpeciesText.habitat(context, species)),
            _Fact(icon: Icons.auto_awesome_rounded, title: strings.funFact, value: SpeciesText.fact(context, species)),
            _Fact(icon: Icons.star_rounded, title: strings.collection, value: strings.earnedAt(earnedAt), iconColor: MwColors.sun),
          ],
        ),
      ),
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.icon, required this.title, required this.value, this.iconColor = MwColors.ink});

  final IconData icon;
  final String title;
  final String value;
  final Color iconColor;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: const BoxDecoration(border: Border(top: BorderSide(color: MwColors.creamLine, width: 2))),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(color: const Color(0xFFF1E4C0), borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, size: 20, color: iconColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: MwText.body(12, weight: FontWeight.w700, color: MwColors.creamMuted)),
                  Text(value, style: MwText.body(15, weight: FontWeight.w700, color: MwColors.ink)),
                ],
              ),
            ),
          ],
        ),
      );
}
