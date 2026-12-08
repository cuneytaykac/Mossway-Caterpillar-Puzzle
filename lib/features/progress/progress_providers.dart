import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/storage/storage_providers.dart';
import 'data/stored_progress_repository.dart';
import 'domain/progress_repository.dart';

final progressRepositoryProvider = Provider<ProgressRepository>(
  (ref) => StoredProgressRepository(ref.watch(keyValueStoreProvider)),
);
