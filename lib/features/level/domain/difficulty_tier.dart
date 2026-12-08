import 'level.dart';

enum DifficultyTier { easy, medium, hard }

/// Bir bölümün zorluğunu paketteki sırasına göre üçe böler: en kolay üçte bir
/// "kolay", ortası "orta", en zor üçte bir "zor".
final class DifficultyRanking {
  DifficultyRanking(List<Level> levels)
      : _sorted = [for (final l in levels) l.difficulty]..sort();

  final List<double> _sorted;

  DifficultyTier tierOf(Level level) {
    if (_sorted.isEmpty) return DifficultyTier.easy;
    final rank = _sorted.indexOf(level.difficulty) / _sorted.length;
    if (rank < 1 / 3) return DifficultyTier.easy;
    if (rank < 2 / 3) return DifficultyTier.medium;
    return DifficultyTier.hard;
  }
}
