import 'level.dart';

abstract interface class LevelRepository {
  /// Paketteki bütün bölümler, numara sırasıyla.
  Future<List<Level>> loadPack();
}
