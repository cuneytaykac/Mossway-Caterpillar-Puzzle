import 'progress.dart';

abstract interface class ProgressRepository {
  Future<Progress> load();

  Future<void> save(Progress progress);
}
