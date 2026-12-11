import 'puzzle.dart';

/// Bölümün üçlü içindeki rolü: oyunda "Kolay / Orta / Zor" etiketi olur.
enum LevelTier { easy, medium, hard }

/// Üretici çıktısı: bulmaca, onun tek çözümü ve zorluk puanı.
final class GeneratedLevel {
  const GeneratedLevel({
    required this.puzzle,
    required this.solution,
    required this.difficulty,
    this.tier = LevelTier.easy,
  });

  final Puzzle puzzle;
  final List<int> solution;
  final double difficulty;
  final LevelTier tier;

  /// Aynı bölümün iki kez pakete girmemesi için kullanılan imza.
  String get signature =>
      '${puzzle.grid.size}:${solution.join(',')}:${puzzle.numbers.join(',')}';

  List<String> get rules => [
        'numbers',
        if (puzzle.walls.isNotEmpty) 'walls',
        if (puzzle.tunnels.isNotEmpty) 'tunnel',
        if (puzzle.slip.isNotEmpty) 'slip',
        if (puzzle.curl.isNotEmpty) 'curl',
      ];

  GeneratedLevel withTier(LevelTier tier) => GeneratedLevel(
        puzzle: puzzle,
        solution: solution,
        difficulty: difficulty,
        tier: tier,
      );
}
