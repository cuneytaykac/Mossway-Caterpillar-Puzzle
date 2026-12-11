import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../level/level_providers.dart';
import 'domain/region.dart';

/// [levelId] bitince açılan bölge; açılan yoksa null.
final openedRegionProvider = Provider.family<Region?, int>((ref, levelId) {
  final levels = ref.watch(levelPackProvider).value;
  if (levels == null) return null;
  return Regions.openedBy(levelId, levels);
});

/// Numarasıyla bölge; paket yüklenmemişse kuralı bilinmez.
final regionProvider = Provider.family<Region, int>((ref, index) {
  final levels = ref.watch(levelPackProvider).value;
  return levels == null ? Region(index: index) : Regions.at(index, levels);
});
