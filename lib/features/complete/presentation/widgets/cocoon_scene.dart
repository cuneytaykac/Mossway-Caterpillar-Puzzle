import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/painting/path_effects.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/butterfly_drawing.dart';
import '../../../level/domain/level.dart';

/// "Tarla tamam" görseli (tasarım: Bot-Tamam): bitirilen bölümün yolu yenmiş
/// toprak olarak, son hücrede koza, kozadan uçan kelebek ve noktalı uçuş yolu.
/// Tasarımdaki 350×320 alandan ekran boyutuna ölçeklenir.
class CocoonScene extends StatelessWidget {
  const CocoonScene({super.key, required this.level, this.width = 306});

  final Level level;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      image: true,
      label: context.strings.cocoonImage,
      child: SizedBox(
        width: width,
        height: width * 320 / 350,
        // Ekran açılınca bir kez oynar: koza kıpırdar, kelebek kanat çırparak
        // kozadan çıkıp yerine konar, arkasında noktalı iz kalır.
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 1900),
          builder: (context, t, _) => CustomPaint(painter: _CocoonPainter(level, t)),
        ),
      ),
    );
  }
}

class _CocoonPainter extends CustomPainter {
  _CocoonPainter(this.level, this.t);

  final Level level;

  /// Animasyon ilerlemesi (0–1). İlk %30'da koza kıpırdar, sonra kelebek uçar.
  final double t;

  static const _wiggleEnd = 0.3;

  /// Küçük tarlanın tasarımdaki yeri ve boyu.
  static const _boardOrigin = Offset(116, 92);
  static const _boardSize = 224.0;

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..save()
      ..scale(size.width / 350, size.height / 320);

    final cell = 204 / level.size;
    Offset centerOf(int row, int col) =>
        _boardOrigin + Offset(10 + (col + 0.5) * cell, 10 + (row + 0.5) * cell);

    _paintBoard(canvas, cell, [for (final c in level.solution) centerOf(c.row, c.col)]);

    final end = level.solution.last;
    final cocoon = centerOf(end.row, end.col);
    final wiggle = t < _wiggleEnd ? math.sin(t / _wiggleEnd * math.pi * 4) * 0.12 : 0.0;
    _paintCocoon(canvas, cocoon, cell / 34, wiggle);

    // Kozadan kelebeğin son yerine uçuş yolu.
    const butterflyAt = Offset(98, 92);
    final flight = Path()
      ..moveTo(cocoon.dx - 4, cocoon.dy - 16)
      ..cubicTo(cocoon.dx - 10, cocoon.dy - 70, 170, 100, butterflyAt.dx, butterflyAt.dy);
    final metric = flight.computeMetrics().first;
    final fly = t <= _wiggleEnd
        ? 0.0
        : Curves.easeOutCubic.transform((t - _wiggleEnd) / (1 - _wiggleEnd));
    final travelled = metric.length * fly;

    // Noktalı iz yalnızca kelebeğin geçtiği yerde.
    final dot = Paint()..color = const Color(0xFFFFF4DC);
    for (final p in PathEffects.dotsAlong(metric.extractPath(0, travelled), 14)) {
      canvas.drawCircle(p, 2, dot);
    }

    if (t > _wiggleEnd * 0.8) {
      final position = metric.getTangentForOffset(travelled)?.position ?? butterflyAt;
      // Uçarken kanat çırpar, konunca açık kalır; kozadan küçük çıkıp büyür.
      final flap = fly >= 1 ? 1.0 : 0.55 + 0.45 * math.cos(fly * math.pi * 10).abs();
      const ButterflyDrawing(ButterflyPalette.cream).paint(
        canvas,
        at: position,
        scale: 0.35 + 0.85 * fly,
        rotationDegrees: -12 * fly,
        flap: flap,
      );
    }
    canvas.restore();
  }

  void _paintBoard(Canvas canvas, double cell, List<Offset> path) {
    canvas
      ..save()
      ..translate(_boardOrigin.dx, _boardOrigin.dy);
    final frame = Path()
      ..moveTo(14, 4)
      ..lineTo(208, 4)
      ..quadraticBezierTo(221, 5, 220, 18)
      ..lineTo(220, 210)
      ..quadraticBezierTo(218, 222, 206, 221)
      ..lineTo(16, 221)
      ..quadraticBezierTo(3, 219, 4, 208)
      ..lineTo(4, 16)
      ..quadraticBezierTo(5, 4, 14, 4)
      ..close();
    canvas
      ..drawPath(frame, Paint()..color = AppColors.soil900)
      ..drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(8, 8, _boardSize - 16, _boardSize - 16),
          const Radius.circular(16),
        ),
        Paint()..color = AppColors.soil700,
      )
      ..restore();

    if (path.length < 2) return;
    final trail = Path()..moveTo(path.first.dx, path.first.dy);
    for (final p in path.skip(1)) {
      trail.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(
      trail,
      Paint()
        ..color = AppColors.soil700
        ..style = PaintingStyle.stroke
        ..strokeWidth = cell * 0.98
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    final crumb = Paint()..color = AppColors.soil500.withValues(alpha: 0.5);
    for (final p in PathEffects.dotsAlong(trail.shift(const Offset(6, 8)), 10)) {
      canvas.drawCircle(p, 1.5, crumb);
    }
  }

  void _paintCocoon(Canvas canvas, Offset at, double scale, double wiggle) {
    canvas
      ..save()
      ..translate(at.dx, at.dy)
      ..scale(scale)
      ..rotate(wiggle);
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(0, 13.6), width: 20.4, height: 10),
      Paint()..color = const Color(0x33000000),
    );
    final body = Path()
      ..moveTo(0, -14.3)
      ..cubicTo(10.2, -13.6, 10.9, 10.2, 0, 14.3)
      ..cubicTo(-10.9, 10.2, -10.2, -13.6, 0, -14.3)
      ..close();
    canvas.drawPath(
      body,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.3, -0.4),
          radius: 0.8,
          colors: [Color(0xFFE6DCC0), Color(0xFFA89470)],
        ).createShader(const Rect.fromLTWH(-11, -14.3, 22, 28.6)),
    );
    canvas.drawPath(
      Path()
        ..moveTo(-8.2, -6)
        ..quadraticBezierTo(0, 2, 8.2, -6)
        ..moveTo(-8.8, 8)
        ..quadraticBezierTo(0, 16, 8.8, 8),
      Paint()
        ..color = const Color(0xFF9C7A45)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_CocoonPainter oldDelegate) =>
      oldDelegate.level != level || oldDelegate.t != t;
}
