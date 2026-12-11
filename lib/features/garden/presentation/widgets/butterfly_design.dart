import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

/// Kanat biçimleri: 200×140 kutuda, gövdenin sağındaki kanat (x = 100'den sağa).
/// Sol kanat aynalanarak çizilir. Yollar SVG yol söz diziminin bir alt kümesiyle
/// (M, L, C, Z; mutlak koordinatlar) yazılır.
enum WingShape {
  // Ön kanatlar
  std('M103 60 C114 34 140 13 170 7 C185 4 196 9 196 18 C195 34 185 52 168 64 C150 74 126 75 104 72 Z'),
  long('M103 62 C120 44 150 22 182 12 C192 9 198 14 196 22 C192 34 176 50 150 62 C134 69 118 72 104 72 Z'),
  falcate('M103 60 C116 32 146 10 186 2 C194 1 197 6 194 12 C186 30 180 50 168 64 C150 74 126 75 104 72 Z'),
  big('M103 58 C116 30 148 8 190 4 C197 4 199 9 196 16 C188 36 170 56 150 66 C134 73 118 74 104 72 Z'),
  round('M103 60 C114 38 138 20 164 14 C182 10 194 16 192 28 C190 42 180 56 164 66 C146 74 124 74 104 72 Z'),
  scallop('M103 60 C114 34 140 13 170 7 L178 10 L188 8 L190 16 L196 20 L190 30 L186 44 L178 50 L172 60 C150 72 126 75 104 72 Z'),
  // Arka kanatlar
  stdHind('M104 73 C130 74 156 77 168 91 C175 101 171 116 159 124 C147 132 128 130 116 121 C106 111 102 93 104 77 Z'),
  tailHind('M104 73 C130 74 156 77 168 91 C175 101 172 114 163 121 L168 138 C164 140 160 138 157 126 C145 132 127 129 116 121 C106 111 102 93 104 77 Z'),
  longHind('M104 73 C124 74 142 78 150 88 C156 96 152 106 142 110 C130 114 116 108 110 100 C104 92 102 84 104 77 Z'),
  roundHind('M104 73 C128 74 150 80 158 94 C164 106 158 118 146 122 C132 126 118 120 110 110 C104 100 102 88 104 77 Z'),
  scallopHind('M104 73 C130 74 156 77 168 91 L172 98 L166 104 L170 112 L160 118 L158 126 L146 126 L138 132 L128 126 L116 124 C106 112 102 93 104 77 Z'),
  twotailHind('M104 73 C130 74 156 77 168 91 C174 100 172 110 166 116 L172 132 L162 120 L156 126 L158 138 L150 126 C140 130 126 128 116 121 C106 111 102 93 104 77 Z');
  const WingShape(this.svg);

  final String svg;

  Path get path => _cache[this] ??= MiniPath.parse(svg);

  static final Map<WingShape, Path> _cache = {};
}

/// Kanadın üstüne, kanat biçimiyle kırpılarak çizilen desen parçası.
sealed class WingMark {
  const WingMark();

  /// Dolgulu şekil (leke, bant).
  factory WingMark.fill(String svg, Color color) = _FillMark;

  /// Çizgi (damar, şerit).
  factory WingMark.stroke(String svg, Color color, double width) = _StrokeMark;

  /// Dolu daire (benek).
  factory WingMark.dot(double x, double y, double radius, Color color) = _DotMark;

  /// Halka.
  factory WingMark.ring(double x, double y, double radius, Color color, double width) = _RingMark;

  /// Kanat kenarı boyunca içe doğru [width] kalınlığında şerit.
  factory WingMark.edge(Color color, double width) = _EdgeMark;

  void paint(Canvas canvas, Path wing);
}

final class _FillMark extends WingMark {
  _FillMark(String svg, this.color) : path = MiniPath.parse(svg);

  final Path path;
  final Color color;

  @override
  void paint(Canvas canvas, Path wing) => canvas.drawPath(path, Paint()..color = color);
}

final class _StrokeMark extends WingMark {
  _StrokeMark(String svg, this.color, this.width) : path = MiniPath.parse(svg);

  final Path path;
  final Color color;
  final double width;

  @override
  void paint(Canvas canvas, Path wing) => canvas.drawPath(
        path,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = width
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
}

final class _DotMark extends WingMark {
  const _DotMark(this.x, this.y, this.radius, this.color);

  final double x;
  final double y;
  final double radius;
  final Color color;

  @override
  void paint(Canvas canvas, Path wing) => canvas.drawCircle(Offset(x, y), radius, Paint()..color = color);
}

final class _RingMark extends WingMark {
  const _RingMark(this.x, this.y, this.radius, this.color, this.width);

  final double x;
  final double y;
  final double radius;
  final Color color;
  final double width;

  @override
  void paint(Canvas canvas, Path wing) => canvas.drawCircle(
        Offset(x, y),
        radius,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = width,
      );
}

final class _EdgeMark extends WingMark {
  const _EdgeMark(this.color, this.width);

  final Color color;
  final double width;

  /// Kanat kırpılı olduğundan, kenarı iki kat kalın çizmek içte [width] bırakır.
  @override
  void paint(Canvas canvas, Path wing) => canvas.drawPath(
        wing,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = width * 2
          ..strokeJoin = StrokeJoin.round,
      );
}

/// Bir türün çizim tarifi: kanat biçimleri, zemin renkleri ve desenler.
final class ButterflyDesign {
  const ButterflyDesign({
    required this.fore,
    required this.hind,
    required this.foreColors,
    required this.hindColors,
    required this.outline,
    required this.outlineWidth,
    required this.tint,
    required this.foreMarks,
    required this.hindMarks,
  });

  final WingShape fore;
  final WingShape hind;

  /// Zemin: merkezden kenara radyal geçiş (iç, dış).
  final (Color, Color) foreColors;
  final (Color, Color) hindColors;
  final Color outline;
  final double outlineWidth;

  /// Albüm rozetinin açık zemin rengi.
  final Color tint;
  final List<WingMark> foreMarks;
  final List<WingMark> hindMarks;

  void paintHind(Canvas canvas) => _paintWing(canvas, hind.path, hindColors, hindMarks);

  void paintFore(Canvas canvas) => _paintWing(canvas, fore.path, foreColors, foreMarks);

  void _paintWing(Canvas canvas, Path wing, (Color, Color) colors, List<WingMark> marks) {
    canvas
      ..drawPath(
        wing,
        Paint()..shader = ui.Gradient.radial(const Offset(120, 70), 90, [colors.$1, colors.$2]),
      )
      ..save()
      ..clipPath(wing);
    for (final mark in marks) {
      mark.paint(canvas, wing);
    }
    canvas
      ..restore()
      ..drawPath(
        wing,
        Paint()
          ..color = outline
          ..style = PaintingStyle.stroke
          ..strokeWidth = outlineWidth
          ..strokeJoin = StrokeJoin.round,
      );
  }
}

/// SVG yol söz diziminin küçük bir alt kümesini (M, L, C, Z; mutlak) okur.
abstract final class MiniPath {
  static final _token = RegExp(r'[MLCZ]|-?\d*\.?\d+');

  static Path parse(String svg) {
    final tokens = [for (final m in _token.allMatches(svg)) m.group(0)!];
    final path = Path();
    var i = 0;
    var command = 'M';
    double next() => double.parse(tokens[i++]);
    while (i < tokens.length) {
      final t = tokens[i];
      if (t == 'M' || t == 'L' || t == 'C' || t == 'Z') {
        command = t;
        i++;
        if (t == 'Z') {
          path.close();
          continue;
        }
      }
      switch (command) {
        case 'M':
          path.moveTo(next(), next());
          command = 'L';
        case 'L':
          path.lineTo(next(), next());
        case 'C':
          path.cubicTo(next(), next(), next(), next(), next(), next());
        default:
          i++;
      }
    }
    return path;
  }
}
