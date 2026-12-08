import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../level/level_providers.dart';
import 'progress_view_model.dart';

/// Bitirilen bölümlerde yenen toplam yaprak (üst çubuktaki sayaç).
final leafTotalProvider = Provider<int>((ref) {
  final progress = ref.watch(progressViewModelProvider).value;
  final levels = ref.watch(levelPackProvider).value;
  if (progress == null || levels == null) return 0;
  return levels
      .where((l) => l.id <= progress.highestCompleted)
      .fold<int>(0, (sum, l) => sum + l.cellCount);
});
