import 'dart:math';

import '../model/generated_level.dart';
import '../pipeline/level_pipeline.dart';
import 'tier_spec.dart';

/// Grupları sırayla üretir; her grupta adayları zorluğa göre sıralayıp
/// kolaydan zora yayılan bir seçim yapar.
final class PackBuilder {
  const PackBuilder(this.pipeline);

  final LevelPipeline pipeline;

  List<GeneratedLevel> build(
    List<TierSpec> tiers,
    Random random, {
    void Function(String message)? onProgress,
  }) {
    final pack = <GeneratedLevel>[];
    final seen = <String>{};
    for (final tier in tiers) {
      final watch = Stopwatch()..start();
      final candidates = <GeneratedLevel>[];
      final wanted = tier.count * tier.candidatesPerLevel;
      while (candidates.length < wanted) {
        final level = pipeline.generate(tier, random);
        if (seen.add(level.signature)) candidates.add(level);
      }
      candidates.sort((a, b) => a.difficulty.compareTo(b.difficulty));
      pack.addAll(_select(candidates, tier));
      onProgress?.call(
        '${tier.name}: ${tier.count} bölüm, $wanted aday, '
        '${watch.elapsedMilliseconds} ms',
      );
    }
    return pack;
  }

  List<GeneratedLevel> _select(List<GeneratedLevel> sorted, TierSpec tier) {
    if (tier.pickEasiest || tier.count == 1) {
      return sorted.take(tier.count).toList();
    }
    final last = sorted.length - 1;
    return [
      for (var i = 0; i < tier.count; i++)
        sorted[(i * last / (tier.count - 1)).round()],
    ];
  }
}
