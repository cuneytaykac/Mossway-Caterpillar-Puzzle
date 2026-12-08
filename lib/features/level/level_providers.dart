import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'data/asset_level_repository.dart';
import 'domain/difficulty_tier.dart';
import 'domain/level.dart';
import 'domain/level_repository.dart';

final levelRepositoryProvider =
    Provider<LevelRepository>((ref) => const AssetLevelRepository());

/// Bütün paket; bir kez yüklenir, uygulama boyunca bellekte kalır.
final levelPackProvider = FutureProvider<List<Level>>(
  (ref) => ref.watch(levelRepositoryProvider).loadPack(),
);

/// Numarası verilen bölüm. Yalnızca paket yüklendikten sonra okunmalıdır
/// (ekranlar önce [levelPackProvider]'ı bekler).
final levelByIdProvider = Provider.family<Level, int>((ref, id) {
  final pack = ref.watch(levelPackProvider).requireValue;
  return pack[id - 1];
});

/// Paketteki zorluk sıralaması; zorluk etiketleri buradan hesaplanır.
final difficultyRankingProvider = Provider<DifficultyRanking>((ref) {
  final pack = ref.watch(levelPackProvider).value ?? const <Level>[];
  return DifficultyRanking(pack);
});
