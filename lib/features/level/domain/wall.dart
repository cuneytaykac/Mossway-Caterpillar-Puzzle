import 'cell.dart';

/// İki komşu hücre arasındaki çit. Sıra önemsizdir.
final class Wall {
  factory Wall(Cell a, Cell b) => _before(a, b) ? Wall._(a, b) : Wall._(b, a);

  const Wall._(this.a, this.b);

  final Cell a;
  final Cell b;

  static bool _before(Cell x, Cell y) =>
      x.row < y.row || (x.row == y.row && x.col < y.col);

  /// Çit yatay mı (iki hücre üst üste) yoksa dikey mi (yan yana)?
  bool get isBetweenRows => a.col == b.col;

  @override
  bool operator ==(Object other) => other is Wall && other.a == a && other.b == b;

  @override
  int get hashCode => Object.hash(a, b);
}
