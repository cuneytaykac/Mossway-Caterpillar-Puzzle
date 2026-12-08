import '../../../core/storage/key_value_store.dart';
import '../domain/progress.dart';
import '../domain/progress_repository.dart';

final class StoredProgressRepository implements ProgressRepository {
  const StoredProgressRepository(this.store);

  final KeyValueStore store;

  static const _highestKey = 'progress.highestCompleted';

  @override
  Future<Progress> load() async =>
      Progress(highestCompleted: await store.getInt(_highestKey) ?? 0);

  @override
  Future<void> save(Progress progress) =>
      store.setInt(_highestKey, progress.highestCompleted);
}
