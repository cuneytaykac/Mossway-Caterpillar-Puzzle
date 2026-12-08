import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/storage/storage_providers.dart';
import '../level/domain/level.dart';
import '../level/level_providers.dart';
import 'data/stored_seen_rules_repository.dart';
import 'domain/seen_rules_repository.dart';
import 'domain/tutorial_policy.dart';
import 'presentation/seen_rules_view_model.dart';

final seenRulesRepositoryProvider = Provider<SeenRulesRepository>(
  (ref) => StoredSeenRulesRepository(ref.watch(keyValueStoreProvider)),
);

/// Bu bölümde gösterilmesi gereken yeni kural kartı; yoksa `null`.
/// Görülen kurallar yüklenene kadar kart gösterilmez.
final ruleIntroProvider = Provider.family<LevelRule?, int>((ref, levelId) {
  final pack = ref.watch(levelPackProvider).value;
  final seen = ref.watch(seenRulesViewModelProvider).value;
  if (pack == null || seen == null || levelId < 1 || levelId > pack.length) return null;
  final rule = TutorialPolicy.firstAppearanceIn(pack[levelId - 1], pack);
  return rule == null || seen.contains(rule) ? null : rule;
});
