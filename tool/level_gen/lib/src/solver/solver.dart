import '../model/puzzle.dart';

final class SolveResult {
  const SolveResult({required this.solutions, required this.nodes});

  /// Bulunan çözümler (en fazla istenen sınır kadar).
  final List<List<int>> solutions;

  /// Aramanın ziyaret ettiği düğüm sayısı; zorluk puanında kullanılır.
  final int nodes;

  bool get hasSolution => solutions.isNotEmpty;

  bool get isUnique => solutions.length == 1;
}

abstract interface class Solver {
  /// En fazla [limit] çözüm bulana kadar arar.
  SolveResult solve(Puzzle puzzle, {int limit = 2});
}
