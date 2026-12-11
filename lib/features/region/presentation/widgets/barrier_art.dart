import 'dart:math' as math;
import 'dart:ui';

import '../../../../core/painting/svg_path.dart';
import '../../../../core/theme/mw_colors.dart';
import '../../domain/barrier_kind.dart';

/// Bariyer çizimleri. ÜRETİLMİŞ DOSYA: tasarım tuvalindeki (Mossway – Canlı
/// Tasarım, "Bölge bariyerleri" levhası) SVG'lerden `svg2dart.py` ile
/// çevrildi; elle düzenlemek yerine tasarımı değiştirip yeniden üretin.
///
/// Her bariyer 200 birim genişlikte bir *yarım* olarak çizilir; açılırken iki
/// yarım birbirinden ayrılır. Yükseklik bariyere göre değişir ([heightOf]).
abstract final class BarrierArt {
  const BarrierArt._();

  /// Yarımın yerel çizim genişliği.
  static const unitWidth = 200.0;

  /// Yarımın yerel çizim yüksekliği.
  static double heightOf(BarrierKind kind) => switch (kind) {
    BarrierKind.thorn => 70,
    BarrierKind.fence => 80,
    BarrierKind.log => 84,
    BarrierKind.dew => 96,
    BarrierKind.vine => 80,
  };

  /// Bir yarımı 200 x [heightOf] birimlik yerel uzayda çizer.
  static void paintHalf(Canvas canvas, BarrierKind kind) => switch (kind) {
    BarrierKind.thorn => _thorn(canvas),
    BarrierKind.fence => _fence(canvas),
    BarrierKind.log => _log(canvas),
    BarrierKind.dew => _dew(canvas),
    BarrierKind.vine => _vine(canvas),
  };

  static void _path(
    Canvas canvas,
    String d, {
    Color? fill,
    Color? stroke,
    double w = 1,
    StrokeCap cap = StrokeCap.butt,
    StrokeJoin join = StrokeJoin.miter,
  }) {
    final path = SvgPath.parse(d);
    if (fill != null) canvas.drawPath(path, Paint()..color = fill);
    if (stroke != null) {
      canvas.drawPath(
        path,
        Paint()
          ..color = stroke
          ..style = PaintingStyle.stroke
          ..strokeWidth = w
          ..strokeCap = cap
          ..strokeJoin = join,
      );
    }
  }

  static void _rrect(
    Canvas canvas,
    double left,
    double top,
    double width,
    double height,
    double radius, {
    Color? fill,
    Color? stroke,
    double w = 1,
  }) {
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(left, top, width, height),
      Radius.circular(radius),
    );
    if (fill != null) canvas.drawRRect(rect, Paint()..color = fill);
    if (stroke != null) {
      canvas.drawRRect(
        rect,
        Paint()
          ..color = stroke
          ..style = PaintingStyle.stroke
          ..strokeWidth = w,
      );
    }
  }

  static void _oval(
    Canvas canvas,
    double cx,
    double cy,
    double rx,
    double ry, {
    Color? fill,
    Color? stroke,
    double w = 1,
  }) {
    final rect = Rect.fromCenter(
      center: Offset(cx, cy),
      width: rx * 2,
      height: ry * 2,
    );
    if (fill != null) canvas.drawOval(rect, Paint()..color = fill);
    if (stroke != null) {
      canvas.drawOval(
        rect,
        Paint()
          ..color = stroke
          ..style = PaintingStyle.stroke
          ..strokeWidth = w,
      );
    }
  }

  /// Diken çalısı — Kuralsız bölgeler · varsayılan.
  static void _thorn(Canvas canvas) {
    _path(
      canvas,
      'M-8 46 C36 14 68 62 104 34 C142 6 166 56 208 28',
      stroke: MwColors.ink,
      w: 15,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M-8 46 C36 14 68 62 104 34 C142 6 166 56 208 28',
      stroke: MwColors.barrierWood,
      w: 9.5,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M-8 20 C40 54 74 8 112 48 C150 20 172 60 208 14',
      stroke: MwColors.ink,
      w: 13,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M-8 20 C40 54 74 8 112 48 C150 20 172 60 208 14',
      stroke: MwColors.barrierWoodLight,
      w: 7.5,
      cap: StrokeCap.round,
    );
    canvas.save();
    _path(
      canvas,
      'M64 8 C76 2 86 9 81 20 C70 25 60 17 64 8Z',
      fill: MwColors.barrierLeaf,
      stroke: MwColors.barrierLeafLine,
      w: 1.6,
    );
    _path(
      canvas,
      'M136 52 C148 46 158 53 153 64 C142 69 132 61 136 52Z',
      fill: MwColors.barrierLeaf,
      stroke: MwColors.barrierLeafLine,
      w: 1.6,
    );
    _path(
      canvas,
      'M12 56 C24 50 34 57 29 68 C18 73 8 65 12 56Z',
      fill: MwColors.barrierLeaf,
      stroke: MwColors.barrierLeafLine,
      w: 1.6,
    );
    canvas.restore();
    canvas.save();
    _path(
      canvas,
      'M20 34 l9 -14 l3 14Z',
      fill: MwColors.barrierThorn,
      stroke: MwColors.ink,
      w: 1.7,
      join: StrokeJoin.round,
    );
    _path(
      canvas,
      'M46 56 l-10 10 l-1 -14Z',
      fill: MwColors.barrierThorn,
      stroke: MwColors.ink,
      w: 1.7,
      join: StrokeJoin.round,
    );
    _path(
      canvas,
      'M74 26 l12 -9 l-1 14Z',
      fill: MwColors.barrierThorn,
      stroke: MwColors.ink,
      w: 1.7,
      join: StrokeJoin.round,
    );
    _path(
      canvas,
      'M96 44 l-4 15 l-9 -11Z',
      fill: MwColors.barrierThorn,
      stroke: MwColors.ink,
      w: 1.7,
      join: StrokeJoin.round,
    );
    _path(
      canvas,
      'M118 30 l11 -11 l1 15Z',
      fill: MwColors.barrierThorn,
      stroke: MwColors.ink,
      w: 1.7,
      join: StrokeJoin.round,
    );
    _path(
      canvas,
      'M152 20 l13 -6 l-5 14Z',
      fill: MwColors.barrierThorn,
      stroke: MwColors.ink,
      w: 1.7,
      join: StrokeJoin.round,
    );
    _path(
      canvas,
      'M174 48 l-11 9 l-1 -14Z',
      fill: MwColors.barrierThorn,
      stroke: MwColors.ink,
      w: 1.7,
      join: StrokeJoin.round,
    );
    _path(
      canvas,
      'M186 26 l12 -8 l-2 14Z',
      fill: MwColors.barrierThorn,
      stroke: MwColors.ink,
      w: 1.7,
      join: StrokeJoin.round,
    );
    _path(
      canvas,
      'M60 48 l-12 7 l2 -14Z',
      fill: MwColors.barrierThorn,
      stroke: MwColors.ink,
      w: 1.7,
      join: StrokeJoin.round,
    );
    _path(
      canvas,
      'M130 58 l-3 14 l-10 -10Z',
      fill: MwColors.barrierThorn,
      stroke: MwColors.ink,
      w: 1.7,
      join: StrokeJoin.round,
    );
    canvas.restore();
    canvas.save();
    _oval(
      canvas,
      118,
      22,
      4.6,
      4.6,
      fill: MwColors.wildBerry,
      stroke: MwColors.wildBerryLine,
      w: 1.5,
    );
    _oval(
      canvas,
      126,
      18,
      4,
      4,
      fill: MwColors.wildBerryLight,
      stroke: MwColors.wildBerryLine,
      w: 1.5,
    );
    _oval(
      canvas,
      123,
      27,
      3.6,
      3.6,
      fill: MwColors.wildBerryDeep,
      stroke: MwColors.wildBerryLine,
      w: 1.5,
    );
    _oval(
      canvas,
      34,
      20,
      4.2,
      4.2,
      fill: MwColors.wildBerry,
      stroke: MwColors.wildBerryLine,
      w: 1.5,
    );
    _oval(
      canvas,
      41,
      24,
      3.6,
      3.6,
      fill: MwColors.wildBerryLight,
      stroke: MwColors.wildBerryLine,
      w: 1.5,
    );
    _oval(
      canvas,
      168,
      36,
      4.4,
      4.4,
      fill: MwColors.wildBerry,
      stroke: MwColors.wildBerryLine,
      w: 1.5,
    );
    _oval(
      canvas,
      175,
      32,
      3.5,
      3.5,
      fill: MwColors.wildBerryLight,
      stroke: MwColors.wildBerryLine,
      w: 1.5,
    );
    canvas.restore();
  }

  /// Tahta çit — Bölge 3 · Çitler.
  static void _fence(Canvas canvas) {
    _path(
      canvas,
      'M6 20 L14 7 L22 20 L22 74 L6 74Z',
      fill: MwColors.fencePost,
      stroke: MwColors.ink,
      w: 2.6,
      join: StrokeJoin.round,
    );
    _path(
      canvas,
      'M54 20 L62 7 L70 20 L70 74 L54 74Z',
      fill: MwColors.fencePost,
      stroke: MwColors.ink,
      w: 2.6,
      join: StrokeJoin.round,
    );
    _path(
      canvas,
      'M102 20 L110 7 L118 20 L118 74 L102 74Z',
      fill: MwColors.fencePost,
      stroke: MwColors.ink,
      w: 2.6,
      join: StrokeJoin.round,
    );
    _path(
      canvas,
      'M150 20 L158 7 L166 20 L166 74 L150 74Z',
      fill: MwColors.fencePost,
      stroke: MwColors.ink,
      w: 2.6,
      join: StrokeJoin.round,
    );
    _path(
      canvas,
      'M186 20 L194 7 L202 20 L202 74 L186 74Z',
      fill: MwColors.fencePost,
      stroke: MwColors.ink,
      w: 2.6,
      join: StrokeJoin.round,
    );
    _rrect(
      canvas,
      -10,
      24,
      216,
      11,
      5,
      fill: MwColors.fence,
      stroke: MwColors.ink,
      w: 2.6,
    );
    _rrect(
      canvas,
      -10,
      50,
      216,
      11,
      5,
      fill: MwColors.fence,
      stroke: MwColors.ink,
      w: 2.6,
    );
    _path(
      canvas,
      'M4 12 L200 66 L194 77 L-2 23Z',
      fill: MwColors.fenceBoard,
      stroke: MwColors.ink,
      w: 2.6,
      join: StrokeJoin.round,
    );
    _oval(
      canvas,
      14,
      29,
      2.4,
      2.4,
      fill: MwColors.barrierWoodLight,
      stroke: MwColors.ink,
      w: 1.3,
    );
    _oval(
      canvas,
      14,
      55,
      2.4,
      2.4,
      fill: MwColors.barrierWoodLight,
      stroke: MwColors.ink,
      w: 1.3,
    );
    _oval(
      canvas,
      62,
      29,
      2.4,
      2.4,
      fill: MwColors.barrierWoodLight,
      stroke: MwColors.ink,
      w: 1.3,
    );
    _oval(
      canvas,
      62,
      55,
      2.4,
      2.4,
      fill: MwColors.barrierWoodLight,
      stroke: MwColors.ink,
      w: 1.3,
    );
    _oval(
      canvas,
      110,
      29,
      2.4,
      2.4,
      fill: MwColors.barrierWoodLight,
      stroke: MwColors.ink,
      w: 1.3,
    );
    _oval(
      canvas,
      110,
      55,
      2.4,
      2.4,
      fill: MwColors.barrierWoodLight,
      stroke: MwColors.ink,
      w: 1.3,
    );
    _oval(
      canvas,
      158,
      29,
      2.4,
      2.4,
      fill: MwColors.barrierWoodLight,
      stroke: MwColors.ink,
      w: 1.3,
    );
    _oval(
      canvas,
      158,
      55,
      2.4,
      2.4,
      fill: MwColors.barrierWoodLight,
      stroke: MwColors.ink,
      w: 1.3,
    );
    _oval(
      canvas,
      194,
      29,
      2.4,
      2.4,
      fill: MwColors.barrierWoodLight,
      stroke: MwColors.ink,
      w: 1.3,
    );
    _oval(
      canvas,
      194,
      55,
      2.4,
      2.4,
      fill: MwColors.barrierWoodLight,
      stroke: MwColors.ink,
      w: 1.3,
    );
    _oval(
      canvas,
      86,
      40,
      3,
      3,
      fill: MwColors.barrierWoodLight,
      stroke: MwColors.ink,
      w: 1.4,
    );
  }

  /// Devrilmiş kütük — Bölge 5 · Kütük tünelleri.
  static void _log(Canvas canvas) {
    _rrect(
      canvas,
      -14,
      16,
      190,
      54,
      18,
      fill: MwColors.bark,
      stroke: MwColors.ink,
      w: 3,
    );
    _path(
      canvas,
      'M-6 32 C40 28 96 36 150 31',
      stroke: MwColors.logBarkLine,
      w: 3.4,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M-6 46 C44 51 100 43 152 49',
      stroke: MwColors.logBarkLine,
      w: 3,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M18 58 C52 61 90 56 128 60',
      stroke: MwColors.logBarkLine,
      w: 2.4,
      cap: StrokeCap.round,
    );
    canvas.save();
    _path(
      canvas,
      'M14 18 C26 10 42 14 40 22 C30 27 16 25 14 18Z',
      fill: MwColors.mossBright,
      stroke: MwColors.mossBrightLine,
      w: 1.8,
    );
    _path(
      canvas,
      'M78 16 C92 9 110 13 106 22 C94 26 80 24 78 16Z',
      fill: MwColors.mossBright,
      stroke: MwColors.mossBrightLine,
      w: 1.8,
    );
    canvas.restore();
    _oval(
      canvas,
      166,
      43,
      14,
      27,
      fill: MwColors.logWood,
      stroke: MwColors.ink,
      w: 3,
    );
    _oval(canvas, 166, 43, 9, 18, stroke: MwColors.logRing, w: 2.4);
    _oval(canvas, 166, 43, 5, 11, fill: MwColors.ink);
  }

  /// Çiy perdesi — Bölge 9 · Kaygan yapraklar.
  static void _dew(Canvas canvas) {
    _path(
      canvas,
      'M0 12 C-15 36 -12 34 -2 56 C12 34 15 36 0 12Z',
      fill: MwColors.dewLeafBack,
      stroke: MwColors.dewLeafBackLine,
      w: 2,
    );
    _path(
      canvas,
      'M36 12 C21 36 24 42 39 64 C48 42 51 36 36 12Z',
      fill: MwColors.dewLeafBack,
      stroke: MwColors.dewLeafBackLine,
      w: 2,
    );
    _path(
      canvas,
      'M74 12 C59 36 62 48 71 70 C86 48 89 36 74 12Z',
      fill: MwColors.dewLeafBack,
      stroke: MwColors.dewLeafBackLine,
      w: 2,
    );
    _path(
      canvas,
      'M112 12 C97 36 100 36 116 58 C124 36 127 36 112 12Z',
      fill: MwColors.dewLeafBack,
      stroke: MwColors.dewLeafBackLine,
      w: 2,
    );
    _path(
      canvas,
      'M150 12 C135 36 138 44 147 66 C162 44 165 36 150 12Z',
      fill: MwColors.dewLeafBack,
      stroke: MwColors.dewLeafBackLine,
      w: 2,
    );
    _path(
      canvas,
      'M188 12 C173 36 176 38 191 60 C200 38 203 36 188 12Z',
      fill: MwColors.dewLeafBack,
      stroke: MwColors.dewLeafBackLine,
      w: 2,
    );
    _path(
      canvas,
      'M-10 12 C50 3 140 20 210 10',
      stroke: MwColors.ink,
      w: 14,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M-10 12 C50 3 140 20 210 10',
      stroke: MwColors.dewVine,
      w: 9,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M-10 9 C50 0 140 17 210 7',
      stroke: MwColors.dewVineLight.withValues(alpha: 0.85),
      w: 3,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M18 12 C3 36 6 54 15 76 C30 54 33 36 18 12Z',
      fill: MwColors.dewLeaf,
      stroke: MwColors.dewLeafLine,
      w: 2.2,
    );
    _path(canvas, 'M18 17 Q16 47 15 71', stroke: MwColors.dewVein, w: 2.1);
    _path(
      canvas,
      'M17 31 l-9 -5 M17 31 l9 -5',
      stroke: MwColors.dewVein,
      w: 1.5,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M17 44 l-7 -5 M17 44 l7 -5',
      stroke: MwColors.dewVein,
      w: 1.5,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M17 57 l-5 -5 M17 57 l5 -5',
      stroke: MwColors.dewVein,
      w: 1.5,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M11 34 C7 44 9 58 15 64',
      stroke: MwColors.dewGloss.withValues(alpha: 0.34),
      w: 3.4,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M56 12 C41 36 44 70 60 92 C68 70 71 36 56 12Z',
      fill: MwColors.dewLeaf,
      stroke: MwColors.dewLeafLine,
      w: 2.2,
    );
    _path(canvas, 'M56 17 Q58 56 60 87', stroke: MwColors.dewVein, w: 2.1);
    _path(
      canvas,
      'M57 36 l-9 -5 M57 36 l9 -5',
      stroke: MwColors.dewVein,
      w: 1.5,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M57 52 l-7 -5 M57 52 l7 -5',
      stroke: MwColors.dewVein,
      w: 1.5,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M58 68 l-5 -5 M58 68 l5 -5',
      stroke: MwColors.dewVein,
      w: 1.5,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M49 34 C45 52 47 70 53 78',
      stroke: MwColors.dewGloss.withValues(alpha: 0.34),
      w: 3.4,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M94 12 C79 36 82 50 90 72 C106 50 109 36 94 12Z',
      fill: MwColors.dewLeaf,
      stroke: MwColors.dewLeafLine,
      w: 2.2,
    );
    _path(canvas, 'M94 17 Q92 45 90 67', stroke: MwColors.dewVein, w: 2.1);
    _path(
      canvas,
      'M93 30 l-9 -5 M93 30 l9 -5',
      stroke: MwColors.dewVein,
      w: 1.5,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M93 42 l-7 -5 M93 42 l7 -5',
      stroke: MwColors.dewVein,
      w: 1.5,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M92 54 l-5 -5 M92 54 l5 -5',
      stroke: MwColors.dewVein,
      w: 1.5,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M87 34 C83 42 85 55 91 61',
      stroke: MwColors.dewGloss.withValues(alpha: 0.34),
      w: 3.4,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M132 12 C117 36 120 66 135 88 C144 66 147 36 132 12Z',
      fill: MwColors.dewLeaf,
      stroke: MwColors.dewLeafLine,
      w: 2.2,
    );
    _path(canvas, 'M132 17 Q134 54 135 83', stroke: MwColors.dewVein, w: 2.1);
    _path(
      canvas,
      'M133 35 l-9 -5 M133 35 l9 -5',
      stroke: MwColors.dewVein,
      w: 1.5,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M133 50 l-7 -5 M133 50 l7 -5',
      stroke: MwColors.dewVein,
      w: 1.5,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M133 65 l-5 -5 M133 65 l5 -5',
      stroke: MwColors.dewVein,
      w: 1.5,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M125 34 C121 50 123 67 129 74',
      stroke: MwColors.dewGloss.withValues(alpha: 0.34),
      w: 3.4,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M170 12 C155 36 158 56 167 78 C182 56 185 36 170 12Z',
      fill: MwColors.dewLeaf,
      stroke: MwColors.dewLeafLine,
      w: 2.2,
    );
    _path(canvas, 'M170 17 Q168 48 167 73', stroke: MwColors.dewVein, w: 2.1);
    _path(
      canvas,
      'M169 32 l-9 -5 M169 32 l9 -5',
      stroke: MwColors.dewVein,
      w: 1.5,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M169 45 l-7 -5 M169 45 l7 -5',
      stroke: MwColors.dewVein,
      w: 1.5,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M169 58 l-5 -5 M169 58 l5 -5',
      stroke: MwColors.dewVein,
      w: 1.5,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M163 34 C159 45 161 60 167 66',
      stroke: MwColors.dewGloss.withValues(alpha: 0.34),
      w: 3.4,
      cap: StrokeCap.round,
    );
    _oval(
      canvas,
      15,
      84,
      5.8,
      7.7,
      fill: MwColors.dew,
      stroke: MwColors.ink,
      w: 1.8,
    );
    _path(
      canvas,
      'M12.4 83.4 A2.9 2.9 0 0 0 14.7 88.1',
      stroke: MwColors.white,
      w: 1.5,
      cap: StrokeCap.round,
    );
    _oval(
      canvas,
      16.7,
      81.1,
      1.2,
      1.2,
      fill: MwColors.white.withValues(alpha: 0.9),
    );
    _oval(
      canvas,
      60,
      100,
      5.8,
      7.7,
      fill: MwColors.dew,
      stroke: MwColors.ink,
      w: 1.8,
    );
    _path(
      canvas,
      'M57.4 99.4 A2.9 2.9 0 0 0 59.7 104.1',
      stroke: MwColors.white,
      w: 1.5,
      cap: StrokeCap.round,
    );
    _oval(
      canvas,
      61.7,
      97.1,
      1.2,
      1.2,
      fill: MwColors.white.withValues(alpha: 0.9),
    );
    _oval(
      canvas,
      90,
      80,
      5.8,
      7.7,
      fill: MwColors.dew,
      stroke: MwColors.ink,
      w: 1.8,
    );
    _path(
      canvas,
      'M87.4 79.4 A2.9 2.9 0 0 0 89.7 84.1',
      stroke: MwColors.white,
      w: 1.5,
      cap: StrokeCap.round,
    );
    _oval(
      canvas,
      91.7,
      77.1,
      1.2,
      1.2,
      fill: MwColors.white.withValues(alpha: 0.9),
    );
    _oval(
      canvas,
      135,
      96,
      5.8,
      7.7,
      fill: MwColors.dew,
      stroke: MwColors.ink,
      w: 1.8,
    );
    _path(
      canvas,
      'M132.4 95.4 A2.9 2.9 0 0 0 134.7 100.1',
      stroke: MwColors.white,
      w: 1.5,
      cap: StrokeCap.round,
    );
    _oval(
      canvas,
      136.7,
      93.1,
      1.2,
      1.2,
      fill: MwColors.white.withValues(alpha: 0.9),
    );
    _oval(
      canvas,
      167,
      86,
      5.8,
      7.7,
      fill: MwColors.dew,
      stroke: MwColors.ink,
      w: 1.8,
    );
    _path(
      canvas,
      'M164.4 85.4 A2.9 2.9 0 0 0 166.7 90.1',
      stroke: MwColors.white,
      w: 1.5,
      cap: StrokeCap.round,
    );
    _oval(
      canvas,
      168.7,
      83.1,
      1.2,
      1.2,
      fill: MwColors.white.withValues(alpha: 0.9),
    );
    _oval(
      canvas,
      50,
      62,
      4.2,
      5.5,
      fill: MwColors.dew,
      stroke: MwColors.ink,
      w: 1.8,
    );
    _path(
      canvas,
      'M48.1 61.6 A2.1 2.1 0 0 0 49.8 64.9',
      stroke: MwColors.white,
      w: 1.5,
      cap: StrokeCap.round,
    );
    _oval(
      canvas,
      51.3,
      59.9,
      0.8,
      0.8,
      fill: MwColors.white.withValues(alpha: 0.9),
    );
    _oval(
      canvas,
      146,
      70,
      3.8,
      5,
      fill: MwColors.dew,
      stroke: MwColors.ink,
      w: 1.8,
    );
    _path(
      canvas,
      'M144.3 69.6 A1.9 1.9 0 0 0 145.8 72.7',
      stroke: MwColors.white,
      w: 1.5,
      cap: StrokeCap.round,
    );
    _oval(
      canvas,
      147.1,
      68.1,
      0.8,
      0.8,
      fill: MwColors.white.withValues(alpha: 0.9),
    );
    _oval(
      canvas,
      66,
      112,
      4.6,
      6.1,
      fill: MwColors.dew.withValues(alpha: 0.75),
    );
    _path(
      canvas,
      'M63.9 111.5 A2.3 2.3 0 0 0 65.8 115.2',
      stroke: MwColors.white,
      w: 1.5,
      cap: StrokeCap.round,
    );
    _oval(
      canvas,
      67.4,
      109.7,
      0.9,
      0.9,
      fill: MwColors.white.withValues(alpha: 0.9),
    );
    _path(
      canvas,
      'M66 96 L66 104',
      stroke: MwColors.dew.withValues(alpha: 0.45),
      w: 2.4,
      cap: StrokeCap.round,
    );
    _oval(
      canvas,
      124,
      104,
      3.6,
      4.8,
      fill: MwColors.dew.withValues(alpha: 0.75),
    );
    _path(
      canvas,
      'M122.4 103.6 A1.8 1.8 0 0 0 123.8 106.5',
      stroke: MwColors.white,
      w: 1.5,
      cap: StrokeCap.round,
    );
    _oval(
      canvas,
      125.1,
      102.2,
      0.7,
      0.7,
      fill: MwColors.white.withValues(alpha: 0.9),
    );
    _path(
      canvas,
      'M124 92 L124 98',
      stroke: MwColors.dew.withValues(alpha: 0.4),
      w: 2,
      cap: StrokeCap.round,
    );
  }

  /// Sarmaşık düğümü — Bölge 13 · Kıvrık dallar.
  static void _vine(Canvas canvas) {
    canvas.save();
    canvas.translate(22, 16);
    canvas.rotate(-22 * math.pi / 180);
    canvas.scale(1, 1);
    _path(
      canvas,
      'M0 -11 C4 -6 9 -9 11 -5 C13 -1 8 2 5 2 C9 4 10 9 6 10 C3 11 1 8 0 5 C-1 8 -3 11 -6 10 C-10 9 -9 4 -5 2 C-8 2 -13 -1 -11 -5 C-9 -9 -4 -6 0 -11Z',
      fill: MwColors.ivyLeafDark,
      stroke: MwColors.dewLeafBackLine,
      w: 2.2,
      join: StrokeJoin.round,
    );
    _path(
      canvas,
      'M0 -6 V9 M0 -1 L-5 -4 M0 -1 L5 -4 M0 4 L-4 2 M0 4 L4 2',
      stroke: const Color(0xFF3C7A3E),
      w: 1.4,
      cap: StrokeCap.round,
    );
    canvas.restore();
    canvas.save();
    canvas.translate(96, 66);
    canvas.rotate(160 * math.pi / 180);
    canvas.scale(1.05, 1.05);
    _path(
      canvas,
      'M0 -11 C4 -6 9 -9 11 -5 C13 -1 8 2 5 2 C9 4 10 9 6 10 C3 11 1 8 0 5 C-1 8 -3 11 -6 10 C-10 9 -9 4 -5 2 C-8 2 -13 -1 -11 -5 C-9 -9 -4 -6 0 -11Z',
      fill: MwColors.ivyLeafDark,
      stroke: MwColors.dewLeafBackLine,
      w: 2.2,
      join: StrokeJoin.round,
    );
    _path(
      canvas,
      'M0 -6 V9 M0 -1 L-5 -4 M0 -1 L5 -4 M0 4 L-4 2 M0 4 L4 2',
      stroke: const Color(0xFF3C7A3E),
      w: 1.4,
      cap: StrokeCap.round,
    );
    canvas.restore();
    canvas.save();
    canvas.translate(176, 20);
    canvas.rotate(24 * math.pi / 180);
    canvas.scale(0.9, 0.9);
    _path(
      canvas,
      'M0 -11 C4 -6 9 -9 11 -5 C13 -1 8 2 5 2 C9 4 10 9 6 10 C3 11 1 8 0 5 C-1 8 -3 11 -6 10 C-10 9 -9 4 -5 2 C-8 2 -13 -1 -11 -5 C-9 -9 -4 -6 0 -11Z',
      fill: MwColors.ivyLeafDark,
      stroke: MwColors.dewLeafBackLine,
      w: 2.2,
      join: StrokeJoin.round,
    );
    _path(
      canvas,
      'M0 -6 V9 M0 -1 L-5 -4 M0 -1 L5 -4 M0 4 L-4 2 M0 4 L4 2',
      stroke: const Color(0xFF3C7A3E),
      w: 1.4,
      cap: StrokeCap.round,
    );
    canvas.restore();
    _path(
      canvas,
      'M-12 24 C24 48 48 8 82 30 C114 50 132 14 164 28 C186 38 198 20 187 13',
      stroke: MwColors.ink,
      w: 16,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M-12 24 C24 48 48 8 82 30 C114 50 132 14 164 28 C186 38 198 20 187 13',
      stroke: MwColors.vineCord,
      w: 10,
      cap: StrokeCap.round,
    );
    canvas.save();
    canvas.translate(0, -2.4);
    _path(
      canvas,
      'M-12 24 C24 48 48 8 82 30 C114 50 132 14 164 28 C186 38 198 20 187 13',
      stroke: MwColors.vineHighlight.withValues(alpha: 0.7),
      w: 3.2,
      cap: StrokeCap.round,
    );
    canvas.restore();
    _path(
      canvas,
      'M-12 58 C20 32 42 70 72 48 C98 29 122 62 150 44 C170 31 188 48 179 60 C173 69 161 63 166 53',
      stroke: MwColors.ink,
      w: 16,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M-12 58 C20 32 42 70 72 48 C98 29 122 62 150 44 C170 31 188 48 179 60 C173 69 161 63 166 53',
      stroke: MwColors.vineCord,
      w: 10,
      cap: StrokeCap.round,
    );
    canvas.save();
    canvas.translate(0, -2.4);
    _path(
      canvas,
      'M-12 58 C20 32 42 70 72 48 C98 29 122 62 150 44 C170 31 188 48 179 60 C173 69 161 63 166 53',
      stroke: MwColors.vineHighlight.withValues(alpha: 0.7),
      w: 3.2,
      cap: StrokeCap.round,
    );
    canvas.restore();
    _path(
      canvas,
      'M68 24 C78 28 88 38 95 45',
      stroke: MwColors.ink,
      w: 16,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M68 24 C78 28 88 38 95 45',
      stroke: MwColors.vineCord,
      w: 10,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M30 30 C38 22 50 26 47 36 C45 42 37 41 38 35',
      stroke: MwColors.vineTendril,
      w: 2.6,
      cap: StrokeCap.round,
    );
    _path(
      canvas,
      'M128 52 C136 44 148 48 145 58 C143 64 135 63 136 57',
      stroke: MwColors.vineTendril,
      w: 2.6,
      cap: StrokeCap.round,
    );
    canvas.save();
    canvas.translate(58, 14);
    canvas.rotate(-12 * math.pi / 180);
    canvas.scale(1.25, 1.25);
    _path(
      canvas,
      'M0 -11 C4 -6 9 -9 11 -5 C13 -1 8 2 5 2 C9 4 10 9 6 10 C3 11 1 8 0 5 C-1 8 -3 11 -6 10 C-10 9 -9 4 -5 2 C-8 2 -13 -1 -11 -5 C-9 -9 -4 -6 0 -11Z',
      fill: MwColors.ivyLeaf,
      stroke: MwColors.dewLeafLine,
      w: 2.2,
      join: StrokeJoin.round,
    );
    _path(
      canvas,
      'M0 -6 V9 M0 -1 L-5 -4 M0 -1 L5 -4 M0 4 L-4 2 M0 4 L4 2',
      stroke: MwColors.vineTendril,
      w: 1.4,
      cap: StrokeCap.round,
    );
    canvas.restore();
    canvas.save();
    canvas.translate(140, 66);
    canvas.rotate(172 * math.pi / 180);
    canvas.scale(1.2, 1.2);
    _path(
      canvas,
      'M0 -11 C4 -6 9 -9 11 -5 C13 -1 8 2 5 2 C9 4 10 9 6 10 C3 11 1 8 0 5 C-1 8 -3 11 -6 10 C-10 9 -9 4 -5 2 C-8 2 -13 -1 -11 -5 C-9 -9 -4 -6 0 -11Z',
      fill: MwColors.ivyLeaf,
      stroke: MwColors.dewLeafLine,
      w: 2.2,
      join: StrokeJoin.round,
    );
    _path(
      canvas,
      'M0 -6 V9 M0 -1 L-5 -4 M0 -1 L5 -4 M0 4 L-4 2 M0 4 L4 2',
      stroke: MwColors.vineTendril,
      w: 1.4,
      cap: StrokeCap.round,
    );
    canvas.restore();
    canvas.save();
    canvas.translate(14, 56);
    canvas.rotate(-150 * math.pi / 180);
    canvas.scale(1.1, 1.1);
    _path(
      canvas,
      'M0 -11 C4 -6 9 -9 11 -5 C13 -1 8 2 5 2 C9 4 10 9 6 10 C3 11 1 8 0 5 C-1 8 -3 11 -6 10 C-10 9 -9 4 -5 2 C-8 2 -13 -1 -11 -5 C-9 -9 -4 -6 0 -11Z',
      fill: MwColors.ivyLeaf,
      stroke: MwColors.dewLeafLine,
      w: 2.2,
      join: StrokeJoin.round,
    );
    _path(
      canvas,
      'M0 -6 V9 M0 -1 L-5 -4 M0 -1 L5 -4 M0 4 L-4 2 M0 4 L4 2',
      stroke: MwColors.vineTendril,
      w: 1.4,
      cap: StrokeCap.round,
    );
    canvas.restore();
    canvas.save();
    canvas.translate(186, 54);
    canvas.rotate(150 * math.pi / 180);
    canvas.scale(1, 1);
    _path(
      canvas,
      'M0 -11 C4 -6 9 -9 11 -5 C13 -1 8 2 5 2 C9 4 10 9 6 10 C3 11 1 8 0 5 C-1 8 -3 11 -6 10 C-10 9 -9 4 -5 2 C-8 2 -13 -1 -11 -5 C-9 -9 -4 -6 0 -11Z',
      fill: MwColors.ivyLeaf,
      stroke: MwColors.dewLeafLine,
      w: 2.2,
      join: StrokeJoin.round,
    );
    _path(
      canvas,
      'M0 -6 V9 M0 -1 L-5 -4 M0 -1 L5 -4 M0 4 L-4 2 M0 4 L4 2',
      stroke: MwColors.vineTendril,
      w: 1.4,
      cap: StrokeCap.round,
    );
    canvas.restore();
    canvas.save();
    canvas.translate(88, 20);
    canvas.rotate(16 * math.pi / 180);
    canvas.scale(0.95, 0.95);
    _path(
      canvas,
      'M0 -11 C4 -6 9 -9 11 -5 C13 -1 8 2 5 2 C9 4 10 9 6 10 C3 11 1 8 0 5 C-1 8 -3 11 -6 10 C-10 9 -9 4 -5 2 C-8 2 -13 -1 -11 -5 C-9 -9 -4 -6 0 -11Z',
      fill: MwColors.ivyLeaf,
      stroke: MwColors.dewLeafLine,
      w: 2.2,
      join: StrokeJoin.round,
    );
    _path(
      canvas,
      'M0 -6 V9 M0 -1 L-5 -4 M0 -1 L5 -4 M0 4 L-4 2 M0 4 L4 2',
      stroke: MwColors.vineTendril,
      w: 1.4,
      cap: StrokeCap.round,
    );
    canvas.restore();
    canvas.save();
    _oval(
      canvas,
      106,
      62,
      4.4,
      4.4,
      fill: MwColors.wildBerry,
      stroke: MwColors.wildBerryLine,
      w: 1.5,
    );
    _oval(
      canvas,
      113,
      58,
      3.6,
      3.6,
      fill: MwColors.wildBerryLight,
      stroke: MwColors.wildBerryLine,
      w: 1.5,
    );
    _oval(
      canvas,
      110,
      67,
      3.2,
      3.2,
      fill: MwColors.wildBerryDeep,
      stroke: MwColors.wildBerryLine,
      w: 1.5,
    );
    canvas.restore();
  }
}
