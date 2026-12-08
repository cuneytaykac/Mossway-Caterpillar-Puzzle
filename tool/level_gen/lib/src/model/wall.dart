/// İki komşu hücre arasındaki çit. Sıra önemsizdir: `Wall(a, b) == Wall(b, a)`.
final class Wall {
  factory Wall(int a, int b) => a < b ? Wall._(a, b) : Wall._(b, a);

  const Wall._(this.a, this.b);

  final int a;
  final int b;

  @override
  bool operator ==(Object other) => other is Wall && other.a == a && other.b == b;

  @override
  int get hashCode => Object.hash(a, b);

  @override
  String toString() => 'Wall($a|$b)';
}
