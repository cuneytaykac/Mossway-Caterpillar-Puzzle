import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/animation/pulse_provider.dart';
import '../../domain/species.dart';
import 'species_designs.dart';

/// Gerçek bir türün çizimi. [flap] verilirse kanatlar gövdeden açılıp
/// kapanır (arka kanatlar ön kanatları çok kısa bir gecikmeyle izler).
class ButterflyArt extends ConsumerWidget {
  const ButterflyArt({super.key, required this.species, this.width = 200, this.flap, this.semanticLabel});

  final Species species;
  final double width;

  /// Bir kanat çırpışının süresi; `null` ise kanatlar açık durur.
  final Duration? flap;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = Size(width, width * 140 / 200);
    Widget paint(double fore, double hind) =>
        CustomPaint(size: size, painter: ButterflyPainter(species, fore: fore, hind: hind));
    final Widget art;
    final period = flap;
    if (period == null) {
      art = paint(1, 1);
    } else {
      final tick = ref.watch(pulseProvider(period)).value ?? 0;
      art = TweenAnimationBuilder<double>(
        key: ValueKey(tick),
        tween: Tween(begin: 0, end: 1),
        duration: period,
        builder: (context, t, _) => paint(_open(t), _open(math.max(0, t - 0.06))),
      );
    }
    return Semantics(image: semanticLabel != null, label: semanticLabel, excludeSemantics: true, child: art);
  }

  /// 0→1 turda kanadın genişliği: açık (1) → kapalı (0,18) → açık.
  static double _open(double t) => 1 - 0.82 * (1 - math.cos(2 * math.pi * t)) / 2;
}

/// Kelebeği 200×140 birimlik kutuda çizer; gövde x = 100'de. İlk 12 tür
/// burada elle çizilir; diğerleri [SpeciesDesigns] tarifinden çizilir.
class ButterflyPainter extends CustomPainter {
  ButterflyPainter(this.species, {this.fore = 1, this.hind = 1});

  final Species species;

  /// Ön ve arka kanadın yatay açıklığı (1: tam açık).
  final double fore;
  final double hind;

  static const _k = Color(0xFF1A1209);

  static Path _fw() => Path()
    ..moveTo(103, 60)
    ..cubicTo(114, 34, 140, 13, 170, 7)
    ..cubicTo(185, 4, 196, 9, 196, 18)
    ..cubicTo(195, 34, 185, 52, 168, 64)
    ..cubicTo(150, 74, 126, 75, 104, 72)
    ..close();

  static Path _hw() => Path()
    ..moveTo(104, 73)
    ..cubicTo(130, 74, 156, 77, 168, 91)
    ..cubicTo(175, 101, 171, 116, 159, 124)
    ..cubicTo(147, 132, 128, 130, 116, 121)
    ..cubicTo(106, 111, 102, 93, 104, 77)
    ..close();

  static Path _hwTail() => Path()
    ..moveTo(104, 73)
    ..cubicTo(130, 74, 156, 77, 168, 91)
    ..cubicTo(175, 101, 172, 114, 163, 121)
    ..lineTo(168, 138)
    ..cubicTo(164, 140, 160, 138, 157, 126)
    ..cubicTo(145, 132, 127, 129, 116, 121)
    ..cubicTo(106, 111, 102, 93, 104, 77)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final design = SpeciesDesigns.of(species);
    canvas.scale(size.width / 200);
    for (final mirror in [true, false]) {
      canvas.save();
      if (mirror) {
        canvas
          ..translate(200, 0)
          ..scale(-1, 1);
      }
      if (design != null) {
        _wing(canvas, hind, () => design.paintHind(canvas));
        _wing(canvas, fore, () => design.paintFore(canvas));
      } else {
        _wing(canvas, hind, () => _hind(canvas));
        _wing(canvas, fore, () => _fore(canvas));
      }
      canvas.restore();
    }
    _body(canvas);
  }

  void _wing(Canvas canvas, double open, VoidCallback draw) {
    canvas
      ..save()
      ..translate(100, 0)
      ..scale(open, 1)
      ..translate(-100, 0);
    draw();
    canvas.restore();
  }

  // ---- yardımcılar ----
  Paint _fill(Color c) => Paint()..color = c;
  Paint _line(Color c, double w) => Paint()
    ..color = c
    ..style = PaintingStyle.stroke
    ..strokeWidth = w
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;
  Paint _grad(Color a, Color b) =>
      Paint()..shader = ui.Gradient.radial(const Offset(120, 70), 90, [a, b]);
  void _dots(Canvas c, List<Offset> pts, Color color, double r) {
    for (final p in pts) {
      c.drawCircle(p, r, _fill(color));
    }
  }

  void _lines(Canvas c, List<List<double>> segs, Color color, double w) {
    for (final s in segs) {
      final p = Path()..moveTo(s[0], s[1]);
      if (s.length == 4) {
        p.lineTo(s[2], s[3]);
      } else {
        p.cubicTo(s[2], s[3], s[4], s[5], s[6], s[7]);
      }
      c.drawPath(p, _line(color, w));
    }
  }

  void _shape(Canvas c, Path p, Paint fill, {Color outline = _k, double w = 7}) {
    c
      ..drawPath(p, fill)
      ..drawPath(p, _line(outline, w));
  }

  // ---- arka kanat ----
  void _hind(Canvas c) {
    switch (species) {
      case Species.monarch:
        _shape(c, _hw(), _grad(const Color(0xFFFFB347), const Color(0xFFE2620E)), w: 9);
        _lines(c, [
          [106, 78, 130, 80, 150, 86, 164, 98],
          [106, 80, 126, 92, 142, 106, 156, 120],
          [105, 82, 114, 100, 122, 114, 130, 126],
        ], _k, 3.2);
        _dots(c, const [Offset(166, 104), Offset(160, 116), Offset(150, 124), Offset(138, 127)], Colors.white, 2);
      case Species.blueMorpho:
        c.drawPath(_hw(), _fill(const Color(0xFF1B1410)));
        c.drawPath(
            Path()
              ..moveTo(106, 77)
              ..cubicTo(130, 78, 152, 82, 160, 94)
              ..cubicTo(164, 104, 160, 114, 150, 118)
              ..cubicTo(136, 122, 120, 114, 112, 104)
              ..cubicTo(106, 96, 104, 86, 106, 77)
              ..close(),
            _grad(const Color(0xFF7FE3FF), const Color(0xFF0B4FB3)));
        _dots(c, const [Offset(164, 108), Offset(156, 122), Offset(140, 126)], Colors.white, 2.2);
      case Species.swallowtail:
        _shape(c, _hwTail(), _grad(const Color(0xFFFFF2A8), const Color(0xFFF0D14A)), w: 8);
        _lines(c, [
          [126, 118, 142, 124, 158, 118, 166, 104],
        ], _k, 12);
        _lines(c, [
          [128, 117, 142, 122, 156, 117, 163, 106],
        ], const Color(0xFF4A7BEA), 5);
        c
          ..drawCircle(const Offset(116, 114), 7, _fill(const Color(0xFFE2412F)))
          ..drawCircle(const Offset(116, 114), 7, _line(_k, 2.5));
      case Species.peacock:
        _shape(c, _hw(), _fill(const Color(0xFF4A231A)), outline: const Color(0xFF2A140E), w: 6);
        c.drawCircle(const Offset(148, 104), 15, _fill(const Color(0xFF120C08)));
        _dots(c, const [Offset(142, 100), Offset(150, 98), Offset(154, 106), Offset(146, 110)], const Color(0xFF5AA0FF), 2.4);
      case Species.paintedLady:
        _shape(c, _hw(), _grad(const Color(0xFFFFB27A), const Color(0xFFE0703A)), w: 6);
        _dots(c, const [Offset(162, 104), Offset(154, 116), Offset(142, 122), Offset(130, 122)], _k, 3.2);
        _lines(c, [
          [118, 90, 130, 92, 144, 98, 152, 106],
        ], _k, 4);
      case Species.redAdmiral:
        _shape(c, _hw(), _fill(const Color(0xFF231812)), w: 6);
        _lines(c, [
          [134, 126, 150, 126, 164, 116, 168, 100],
        ], const Color(0xFFE5482E), 8);
        _dots(c, const [Offset(144, 125), Offset(158, 119)], _k, 1.8);
      case Species.brimstone:
        _shape(c, _hw(), _grad(const Color(0xFFFFF59A), const Color(0xFFE6D53A)), outline: const Color(0xFF8A7A1A), w: 5);
        c.drawCircle(const Offset(138, 100), 3.5, _fill(const Color(0xFFF08A1A)));
      case Species.largeWhite:
        _shape(c, _hw(), _grad(const Color(0xFFFFFFFF), const Color(0xFFEDEAD8)), outline: const Color(0xFF6E6A5A), w: 5);
        c.drawCircle(const Offset(124, 82), 4, _fill(_k));
      case Species.commonBlue:
        _shape(c, _hw(), _grad(const Color(0xFFB4CCFF), const Color(0xFF5A6FE0)), w: 5);
        _dots(c, const [Offset(162, 106), Offset(154, 118), Offset(142, 124), Offset(130, 124)], const Color(0xFFFF9A3A), 2.6);
      case Species.scarceSwallowtail:
        _shape(c, _hwTail(), _grad(const Color(0xFFFFF8DA), const Color(0xFFF2E3A8)), w: 6);
        _lines(c, [
          [108, 84, 140, 90],
          [112, 98, 150, 106],
        ], _k, 5);
        _lines(c, [
          [126, 118, 142, 124, 158, 118, 166, 104],
        ], _k, 7);
        c
          ..drawCircle(const Offset(118, 114), 6, _fill(const Color(0xFFFF8A2A)))
          ..drawCircle(const Offset(118, 114), 3, _fill(const Color(0xFF3B6FD8)));
      case Species.cloudedYellow:
        _shape(c, _hw(), _grad(const Color(0xFFFFD25A), const Color(0xFFF59A00)), w: 5);
        _lines(c, [
          [132, 126, 148, 128, 164, 118, 168, 100],
        ], _k, 8);
        c.drawCircle(const Offset(134, 100), 4, _fill(const Color(0xFFFF7A1A)));
      case Species.orangeTip:
        _shape(c, _hw(), _grad(const Color(0xFFFFFFFF), const Color(0xFFEFF2E0)), outline: const Color(0xFF6E6A5A), w: 5);
        _dots(c, const [Offset(126, 96), Offset(140, 104), Offset(150, 96), Offset(132, 114), Offset(148, 116), Offset(118, 86)],
            const Color(0xFF9DBB6A), 4.5);
      default:
        break;
    }
  }

  // ---- ön kanat ----
  void _fore(Canvas c) {
    switch (species) {
      case Species.monarch:
        _shape(c, _fw(), _grad(const Color(0xFFFFB347), const Color(0xFFE2620E)), w: 9);
        c.drawPath(
            Path()
              ..moveTo(160, 10)
              ..cubicTo(180, 4, 196, 8, 196, 18)
              ..cubicTo(195, 32, 188, 44, 178, 54)
              ..cubicTo(174, 38, 170, 24, 160, 10)
              ..close(),
            _fill(_k));
        _lines(c, [
          [105, 66, 130, 50, 156, 30, 180, 16],
          [105, 68, 134, 62, 158, 52, 178, 46],
          [106, 70, 134, 70, 156, 64, 170, 60],
          [104, 63, 116, 44, 136, 24, 158, 12],
        ], _k, 3.2);
        _dots(c, const [Offset(184, 14), Offset(190, 22), Offset(186, 32), Offset(176, 22), Offset(180, 42)], Colors.white, 2.2);
        _dots(c, const [Offset(172, 40), Offset(166, 22)], const Color(0xFFFFB347), 2.4);
      case Species.blueMorpho:
        c.drawPath(_fw(), _fill(const Color(0xFF1B1410)));
        c.drawPath(
            Path()
              ..moveTo(106, 62)
              ..cubicTo(118, 42, 140, 26, 160, 22)
              ..cubicTo(172, 20, 178, 28, 174, 40)
              ..cubicTo(168, 54, 150, 66, 106, 70)
              ..close(),
            _grad(const Color(0xFF7FE3FF), const Color(0xFF0B4FB3)));
        _lines(c, [
          [110, 60, 124, 44, 140, 34, 156, 30],
        ], const Color(0xB3C8F3FF), 3);
        _dots(c, const [Offset(186, 16), Offset(190, 28), Offset(182, 44), Offset(174, 56)], Colors.white, 2.3);
      case Species.swallowtail:
        _shape(c, _fw(), _grad(const Color(0xFFFFF2A8), const Color(0xFFF0D14A)), w: 9);
        for (final p in [
          [108.0, 54.0, 118.0, 38.0, 126.0, 42.0, 114.0, 58.0],
          [126.0, 38.0, 138.0, 24.0, 146.0, 28.0, 134.0, 44.0],
          [148.0, 22.0, 160.0, 12.0, 168.0, 16.0, 156.0, 28.0],
        ]) {
          c.drawPath(
              Path()
                ..moveTo(p[0], p[1])
                ..lineTo(p[2], p[3])
                ..lineTo(p[4], p[5])
                ..lineTo(p[6], p[7])
                ..close(),
              _fill(_k));
        }
        c.drawPath(
            Path()
              ..moveTo(172, 10)
              ..cubicTo(186, 6, 196, 10, 196, 18)
              ..cubicTo(195, 34, 185, 52, 168, 64)
              ..cubicTo(166, 46, 170, 26, 172, 10)
              ..close(),
            _fill(_k));
        _dots(c, const [Offset(186, 18), Offset(186, 30), Offset(180, 42), Offset(172, 54)], const Color(0xFFFFF2A8), 2.4);
      case Species.peacock:
        _shape(c, _fw(), _grad(const Color(0xFFE2583E), const Color(0xFF9C2418)), outline: const Color(0xFF3A1A12), w: 6);
        c
          ..drawCircle(const Offset(168, 28), 17, _fill(const Color(0xFFF2D36B)))
          ..drawCircle(const Offset(168, 28), 12, _fill(const Color(0xFFC83A28)))
          ..drawCircle(const Offset(168, 28), 9, _fill(const Color(0xFF2A1A2E)));
        _dots(c, const [Offset(163, 25), Offset(171, 23), Offset(173, 32)], const Color(0xFF7FB4FF), 2.2);
        c.drawCircle(const Offset(165, 31), 1.6, _fill(Colors.white));
      case Species.paintedLady:
        _shape(c, _fw(), _grad(const Color(0xFFFFB27A), const Color(0xFFE0703A)), w: 6);
        c.drawPath(
            Path()
              ..moveTo(150, 12)
              ..cubicTo(176, 2, 196, 8, 196, 18)
              ..cubicTo(195, 34, 186, 48, 172, 58)
              ..cubicTo(170, 40, 164, 24, 150, 12)
              ..close(),
            _fill(_k));
        _dots(c, const [Offset(182, 14), Offset(188, 26), Offset(180, 36), Offset(174, 22)], Colors.white, 3);
        _dots(c, const [Offset(140, 46), Offset(128, 58)], _k, 5);
      case Species.redAdmiral:
        _shape(c, _fw(), _fill(const Color(0xFF231812)), w: 6);
        _lines(c, [
          [116, 48, 134, 40, 150, 46, 160, 60],
        ], const Color(0xFFE5482E), 10);
        _dots(c, const [Offset(176, 18), Offset(186, 24), Offset(184, 36), Offset(168, 30)], Colors.white, 3);
      case Species.brimstone:
        _shape(c, _fw(), _grad(const Color(0xFFFFF59A), const Color(0xFFE6D53A)), outline: const Color(0xFF8A7A1A), w: 5);
        c.drawCircle(const Offset(146, 44), 3.5, _fill(const Color(0xFFF08A1A)));
      case Species.largeWhite:
        _shape(c, _fw(), _grad(const Color(0xFFFFFFFF), const Color(0xFFEDEAD8)), outline: const Color(0xFF6E6A5A), w: 5);
        c.drawPath(
            Path()
              ..moveTo(166, 8)
              ..cubicTo(184, 4, 196, 9, 196, 18)
              ..cubicTo(195, 28, 190, 38, 182, 46)
              ..cubicTo(178, 30, 174, 18, 166, 8)
              ..close(),
            _fill(_k));
        _dots(c, const [Offset(150, 44), Offset(140, 58)], _k, 5);
      case Species.commonBlue:
        _shape(c, _fw(), _grad(const Color(0xFFB4CCFF), const Color(0xFF5A6FE0)), w: 5);
        _lines(c, [
          [112, 62, 130, 48, 150, 36, 168, 30],
        ], const Color(0x80FFFFFF), 3);
      case Species.scarceSwallowtail:
        _shape(c, _fw(), _grad(const Color(0xFFFFF8DA), const Color(0xFFF2E3A8)), w: 6);
        _lines(c, [
          [112, 52, 124, 30],
          [128, 50, 144, 22],
          [146, 50, 162, 14],
          [162, 56, 180, 16],
        ], _k, 6);
      case Species.cloudedYellow:
        _shape(c, _fw(), _grad(const Color(0xFFFFD25A), const Color(0xFFF59A00)), w: 5);
        c.drawPath(
            Path()
              ..moveTo(150, 10)
              ..cubicTo(176, 2, 196, 8, 196, 18)
              ..cubicTo(195, 34, 185, 52, 168, 64)
              ..cubicTo(178, 46, 178, 24, 150, 10)
              ..close(),
            _fill(_k));
        c.drawCircle(const Offset(142, 44), 4.5, _fill(_k));
      case Species.orangeTip:
        _shape(c, _fw(), _grad(const Color(0xFFFFFFFF), const Color(0xFFEFF2E0)), outline: const Color(0xFF6E6A5A), w: 5);
        c.drawPath(
            Path()
              ..moveTo(146, 14)
              ..cubicTo(170, 4, 196, 8, 196, 18)
              ..cubicTo(195, 34, 186, 50, 170, 62)
              ..cubicTo(160, 44, 154, 28, 146, 14)
              ..close(),
            _fill(const Color(0xFFFF8A2A)));
        c.drawPath(
            Path()
              ..moveTo(176, 8)
              ..cubicTo(188, 6, 196, 10, 196, 18)
              ..cubicTo(195, 26, 192, 32, 188, 36)
              ..cubicTo(186, 24, 182, 14, 176, 8)
              ..close(),
            _fill(const Color(0xFF3A3A2A)));
        c.drawCircle(const Offset(140, 40), 3.5, _fill(_k));
      default:
        break;
    }
  }

  // ---- gövde ----
  void _body(Canvas c) {
    _lines(c, [
      [97, 42, 90, 24, 84, 14, 76, 8],
      [103, 42, 110, 24, 116, 14, 124, 8],
    ], _k, 2.2);
    c
      ..drawOval(Rect.fromCenter(center: const Offset(76, 8), width: 6, height: 8), _fill(_k))
      ..drawOval(Rect.fromCenter(center: const Offset(124, 8), width: 6, height: 8), _fill(_k));
    final abdomen = Path()
      ..moveTo(100, 78)
      ..cubicTo(106, 78, 107, 90, 105, 104)
      ..cubicTo(104, 114, 102, 120, 100, 122)
      ..cubicTo(98, 120, 96, 114, 95, 104)
      ..cubicTo(93, 90, 94, 78, 100, 78)
      ..close();
    c.drawPath(abdomen, _fill(const Color(0xFF2A1E16)));
    _lines(c, [
      [95.5, 90, 104.5, 90],
      [95.5, 98, 104.5, 98],
      [96, 106, 104, 106],
      [97, 113, 103, 113],
    ], const Color(0xFF4A3A2E), 1.5);
    final thorax = Rect.fromCenter(center: const Offset(100, 64), width: 15, height: 30);
    c
      ..drawOval(thorax, _fill(const Color(0xFF2A1E16)))
      ..drawOval(thorax, _line(_k, 2));
    _dots(c, const [Offset(97, 58), Offset(103, 62), Offset(98, 68)], const Color(0xD9FFFFFF), 1.3);
    c
      ..drawCircle(const Offset(100, 46), 7, _fill(const Color(0xFF2A1E16)))
      ..drawCircle(const Offset(100, 46), 7, _line(_k, 2));
    _dots(c, const [Offset(96, 45), Offset(104, 45)], Colors.black, 2.2);
    _dots(c, const [Offset(96.6, 44.3), Offset(104.6, 44.3)], Colors.white, 0.8);
  }

  @override
  bool shouldRepaint(ButterflyPainter old) => old.species != species || old.fore != fore || old.hind != hind;
}
