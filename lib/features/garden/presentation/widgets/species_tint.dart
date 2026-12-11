import 'package:material_ui/material_ui.dart';

import '../../domain/species.dart';
import 'species_designs.dart';

/// Rozet zemininde türün rengine uyan açık ton.
Color speciesTint(Species s) => switch (s) {
      Species.monarch => const Color(0xFFFFE2B8),
      Species.blueMorpho => const Color(0xFFCDE8FF),
      Species.swallowtail => const Color(0xFFFFF3B0),
      Species.peacock => const Color(0xFFFFD3C9),
      Species.paintedLady => const Color(0xFFFFDCC2),
      Species.redAdmiral => const Color(0xFFFFD0C4),
      Species.brimstone => const Color(0xFFFAF6B8),
      Species.largeWhite => const Color(0xFFE9F1DE),
      Species.commonBlue => const Color(0xFFDCE3FF),
      Species.scarceSwallowtail => const Color(0xFFF6EED2),
      Species.cloudedYellow => const Color(0xFFFFE6A8),
      Species.orangeTip => const Color(0xFFFFE3CC),
      _ => SpeciesDesigns.of(s)!.tint,
    };
