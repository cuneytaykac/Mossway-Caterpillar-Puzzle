import 'puzzle.dart';

/// Üretici çıktısı: bulmaca, onun tek çözümü ve zorluk puanı.
final class GeneratedLevel {
  const GeneratedLevel({
    required this.puzzle,
    required this.solution,
    required this.difficulty,
  });

  final Puzzle puzzle;
  final List<int> solution;
  final double difficulty;

  /// Aynı bölümün iki kez pakete girmemesi için kullanılan imza.
  String get signature =>
      '${puzzle.grid.size}:${solution.join(',')}:${puzzle.numbers.join(',')}';

  List<String> get rules => [
        'numbers',
        if (puzzle.walls.isNotEmpty) 'walls',
        if (puzzle.oneWay.isNotEmpty) 'oneWay',
      ];
}
