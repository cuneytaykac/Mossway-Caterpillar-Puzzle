import 'dart:ui';

/// SVG yol verisini [Path]'e çevirir: M, L, H, V, C, Q, A, Z ve göreli
/// karşılıkları. Tasarım tuvalindeki çizimler koda aynı yol metniyle
/// taşınabilsin diye var; tam bir SVG çözümleyicisi değil.
abstract final class SvgPath {
  const SvgPath._();

  static final _token = RegExp(r'[A-Za-z]|-?\d*\.?\d+(?:[eE][-+]?\d+)?');
  static final _letter = RegExp(r'^[A-Za-z]$');

  static Path parse(String d) {
    final tokens = [for (final m in _token.allMatches(d)) m.group(0)!];
    final path = Path();
    var point = Offset.zero;
    var subpathStart = Offset.zero;
    var command = 'M';
    var i = 0;
    double n() => double.parse(tokens[i++]);
    Offset pair() => Offset(n(), n());

    while (i < tokens.length) {
      if (_letter.hasMatch(tokens[i])) {
        command = tokens[i];
        i++;
        if (command == 'Z' || command == 'z') {
          path.close();
          point = subpathStart;
          continue;
        }
        if (i >= tokens.length) break;
      }
      final base = point;
      switch (command) {
        case 'M':
        case 'm':
          point = command == 'M' ? pair() : base + pair();
          path.moveTo(point.dx, point.dy);
          subpathStart = point;
          // Art arda gelen sayı çiftleri çizgiye döner (SVG kuralı).
          command = command == 'M' ? 'L' : 'l';
        case 'L':
        case 'l':
          point = command == 'L' ? pair() : base + pair();
          path.lineTo(point.dx, point.dy);
        case 'H':
        case 'h':
          point = Offset(command == 'H' ? n() : base.dx + n(), base.dy);
          path.lineTo(point.dx, point.dy);
        case 'V':
        case 'v':
          point = Offset(base.dx, command == 'V' ? n() : base.dy + n());
          path.lineTo(point.dx, point.dy);
        case 'C':
        case 'c':
          final rel = command == 'c';
          final c1 = rel ? base + pair() : pair();
          final c2 = rel ? base + pair() : pair();
          point = rel ? base + pair() : pair();
          path.cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, point.dx, point.dy);
        case 'Q':
        case 'q':
          final rel = command == 'q';
          final c1 = rel ? base + pair() : pair();
          point = rel ? base + pair() : pair();
          path.quadraticBezierTo(c1.dx, c1.dy, point.dx, point.dy);
        case 'A':
        case 'a':
          final rx = n();
          final ry = n();
          final rotation = n();
          final largeArc = n() != 0;
          final clockwise = n() != 0;
          point = command == 'A' ? pair() : base + pair();
          path.arcToPoint(
            point,
            radius: Radius.elliptical(rx, ry),
            rotation: rotation,
            largeArc: largeArc,
            clockwise: clockwise,
          );
        default:
          i++;
      }
    }
    return path;
  }
}
