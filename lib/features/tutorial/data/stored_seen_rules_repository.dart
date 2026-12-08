import '../../../core/storage/key_value_store.dart';
import '../../level/domain/level.dart';
import '../domain/seen_rules_repository.dart';

final class StoredSeenRulesRepository implements SeenRulesRepository {
  const StoredSeenRulesRepository(this.store);

  final KeyValueStore store;

  static const _key = 'tutorial.seenRules';

  @override
  Future<Set<LevelRule>> load() async {
    final raw = await store.getString(_key) ?? '';
    return {
      for (final name in raw.split(','))
        for (final rule in LevelRule.values)
          if (rule.name == name) rule,
    };
  }

  @override
  Future<void> save(Set<LevelRule> rules) =>
      store.setString(_key, rules.map((r) => r.name).join(','));
}
