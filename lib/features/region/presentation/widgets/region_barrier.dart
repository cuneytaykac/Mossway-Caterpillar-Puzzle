import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/mw_colors.dart';
import '../../domain/barrier_kind.dart';
import 'barrier_art.dart';

/// Bariyerin iki yarımını çizer; [open] 0'da kapalı, 1'de tamamen açıktır.
/// Açılma hareketi bariyere göre değişir: çit kanat gibi devrilir, kütük
/// yuvarlanır, çiy perdesi yukarı kalkıp kaybolur, sarmaşık dönerek çözülür.
class BarrierPainter extends CustomPainter {
  const BarrierPainter({required this.kind, this.open = 0});

  final BarrierKind kind;

  /// 0..1 arası açılma oranı.
  final double open;

  /// İki yarım ortada ek yeri bırakmasın diye hafif bindirir.
  static const _overlap = 1.06;

  /// [width] genişliğinde bir bandın yüksekliği (çizimin oranı korunur).
  static double heightFor(BarrierKind kind, double width) =>
      _unit(width) * BarrierArt.heightOf(kind);

  static double _unit(double width) => width / 2 * _overlap / BarrierArt.unitWidth;

  @override
  void paint(Canvas canvas, Size size) {
    _half(canvas, size, left: true);
    _half(canvas, size, left: false);
  }

  void _half(Canvas canvas, Size size, {required bool left}) {
    final scale = _unit(size.width);
    final w = size.width / 2 * _overlap;
    final h = BarrierArt.heightOf(kind) * scale;
    // Çiy perdesi kalkarken solar; diğerleri ekran dışına çıkar.
    final fades = kind == BarrierKind.dew && open > 0;
    canvas.save();
    if (fades) {
      canvas.saveLayer(
        Rect.fromLTWH(-size.width, -h * 2, size.width * 3, h * 4),
        Paint()..color = MwColors.white.withValues(alpha: (1 - open).clamp(0.0, 1.0)),
      );
    }
    canvas.translate(left ? 0 : size.width, 0);
    // Sağ yarım aynalanır: bundan sonra her iki yarım için -x dışa doğrudur.
    if (!left) canvas.scale(-1, 1);
    _applyOpen(canvas, w, h);
    canvas.scale(scale);
    BarrierArt.paintHalf(canvas, kind);
    if (fades) canvas.restore();
    canvas.restore();
  }

  void _applyOpen(Canvas canvas, double w, double h) {
    if (open <= 0) return;
    switch (kind) {
      case BarrierKind.thorn:
        canvas.translate(-open * w * 1.3, 0);
        _rotate(canvas, -7 * open, Offset(w / 2, h / 2));
      case BarrierKind.fence:
        // Kanat, dış alt köşesinden menteşelenir.
        _rotate(canvas, -82 * open, Offset(w * 0.04, h));
      case BarrierKind.log:
        canvas.translate(-open * w * 1.28, 0);
        _rotate(canvas, -390 * open, Offset(w / 2, h / 2));
      case BarrierKind.dew:
        canvas.translate(0, -open * (h + 8));
      case BarrierKind.vine:
        canvas.translate(-open * w * 1.26, 0);
        _rotate(canvas, 165 * open, Offset(w / 2, h / 2));
    }
  }

  static void _rotate(Canvas canvas, double degrees, Offset pivot) {
    canvas
      ..translate(pivot.dx, pivot.dy)
      ..rotate(degrees * math.pi / 180)
      ..translate(-pivot.dx, -pivot.dy);
  }

  @override
  bool shouldRepaint(BarrierPainter old) => old.kind != kind || old.open != open;
}

/// Yolu kapatan bariyer bandı.
class RegionBarrier extends StatelessWidget {
  const RegionBarrier({
    super.key,
    required this.kind,
    required this.width,
    this.open = 0,
  });

  final BarrierKind kind;
  final double width;
  final double open;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
        child: CustomPaint(
          size: Size(width, BarrierPainter.heightFor(kind, width)),
          painter: BarrierPainter(kind: kind, open: open),
        ),
      );
}
