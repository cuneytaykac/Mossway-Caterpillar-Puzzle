import 'dart:math';

import '../model/generated_level.dart';
import '../pipeline/level_pipeline.dart';
import 'tier_spec.dart';

/// Grupları sırayla üretir; her grupta adayları zorluğa göre sıralar ve
/// grubun [Pick] kuralına göre seçer.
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
      pack.addAll([
        for (final level in _select(candidates, tier)) level.withTier(tier.tier),
      ]);
      onProgress?.call(
        '${tier.name}: ${tier.count} bölüm, $wanted aday, '
        '${watch.elapsedMilliseconds} ms',
      );
    }
    return pack;
  }

  List<GeneratedLevel> _select(List<GeneratedLevel> sorted, TierSpec tier) =>
      switch (tier.pick) {
        Pick.easiest => sorted.take(tier.count).toList(),
        Pick.hardest => sorted.sublist(sorted.length - tier.count),
        Pick.middle => sorted.sublist(
            (sorted.length - tier.count) ~/ 2,
            (sorted.length - tier.count) ~/ 2 + tier.count,
          ),
        Pick.spread => _spread(sorted, tier.count),
      };

  List<GeneratedLevel> _spread(List<GeneratedLevel> sorted, int count) {
    if (count == 1) return [sorted.first];
    final last = sorted.length - 1;
    return [
      for (var i = 0; i < count; i++) sorted[(i * last / (count - 1)).round()],
    ];
  }
}
