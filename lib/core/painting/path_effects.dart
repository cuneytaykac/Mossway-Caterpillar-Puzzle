import 'dart:ui';

/// Flutter'da kesik çizgi yok; yol boyunca ölçüp parçalar ya da noktalar
/// üreten yardımcılar.
abstract final class PathEffects {
  /// [path] boyunca her [spacing] birimde bir nokta konumu.
  static Iterable<Offset> dotsAlong(Path path, double spacing, {double start = 0}) sync* {
    for (final metric in path.computeMetrics()) {
      for (var d = start; d <= metric.length; d += spacing) {
        final tangent = metric.getTangentForOffset(d);
        if (tangent != null) yield tangent.position;
      }
    }
  }

  /// [path]'in her noktasından normal yönünde [distance] kadar kaydırılmış
  /// paralel çizgisi (tırtılın yan gölgeleri için).
  static Path offsetCurve(Path path, double distance, {double step = 2}) {
    final out = Path();
    for (final metric in path.computeMetrics()) {
      var first = true;
      for (var d = 0.0; d <= metric.length + 0.001; d += step) {
        final t = metric.getTangentForOffset(d > metric.length ? metric.length : d);
        if (t == null) continue;
        final normal = Offset(-t.vector.dy, t.vector.dx);
        final p = t.position + normal * distance;
        if (first) {
          out.moveTo(p.dx, p.dy);
          first = false;
        } else {
          out.lineTo(p.dx, p.dy);
        }
      }
    }
    return out;
  }

  /// [path]'i [dash] uzunluğunda parçalara, aralarında [gap] boşlukla böler.
  static Path dashed(Path path, double dash, double gap) {
    final out = Path();
    for (final metric in path.computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += dash + gap) {
        out.addPath(metric.extractPath(d, d + dash), Offset.zero);
      }
    }
    return out;
  }
}
