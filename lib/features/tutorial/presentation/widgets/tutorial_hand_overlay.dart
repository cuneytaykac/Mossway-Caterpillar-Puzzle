import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/animation/pulse_provider.dart';
import '../../../game/presentation/widgets/board_geometry.dart';
import '../../../level/domain/cell.dart';

/// Öğreticide sıradaki yaprakları gösteren el (tasarım: Bot-Ogretici):
/// baştan hedefe kesik çizgi ve ok, yol boyunca kayan el. Döngü,
/// [pulseProvider] ile her turda yeniden başlatılan örtük animasyondur.
class TutorialHandOverlay extends ConsumerWidget {
  const TutorialHandOverlay({super.key, required this.gridSize, required this.route});

  final int gridSize;

  /// Baş hücre ve ardından gidilecek hücreler.
  final List<Cell> route;

  static const _loop = Duration(milliseconds: 1800);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (route.length < 2) return const SizedBox.shrink();
    final tick = ref.watch(pulseProvider(_loop)).value ?? 0;
    return IgnorePointer(
      child: TweenAnimationBuilder<double>(
        key: ValueKey(tick),
        tween: Tween(begin: 0, end: 1),
        duration: _loop - const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        builder: (context, t, _) => CustomPaint(
          painter: _HandPainter(gridSize: gridSize, route: route, t: t),
        ),
      ),
    );
  }
}

class _HandPainter extends CustomPainter {
  _HandPainter({required this.gridSize, required this.route, required this.t});

  final int gridSize;
  final List<Cell> route;
  final double t;

  static const _cream = Color(0xFFFFF4DC);

  @override
  void paint(Canvas canvas, Size size) {
    final g = BoardGeometry(gridSize: gridSize, side: size.width);
    final s = g.cellSize / 75; // tasarım 4×4, hücre 75
    final points = [for (final c in route) g.centerOf(c)];

    // Kesik çizgi: baştan biraz ileriden son hücreye.
    final line = Paint()
      ..color = _cream
      ..strokeWidth = 5 * s
      ..strokeCap = StrokeCap.round;
    for (var i = 1; i < points.length; i++) {
      final a = points[i - 1];
      final b = points[i];
      final length = (b - a).distance;
      for (var d = (i == 1 ? 22 * s : 0.0); d < length; d += 14 * s) {
        final p = Offset.lerp(a, b, d / length)!;
        canvas.drawLine(p, p, line);
      }
    }

    // Ok ucu son hücrede.
    final last = points.last;
    final dir = _unit(points.last - points[points.length - 2]);
    final normal = Offset(-dir.dy, dir.dx);
    canvas.drawPath(
      Path()
        ..moveTo((last - dir * 16 * s + normal * 12 * s).dx, (last - dir * 16 * s + normal * 12 * s).dy)
        ..lineTo(last.dx, last.dy)
        ..lineTo((last - dir * 16 * s - normal * 12 * s).dx, (last - dir * 16 * s - normal * 12 * s).dy),
      Paint()
        ..color = _cream
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5 * s
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    // Elin ucu yol boyunca kayar.
    final tip = _along(points, t);
    canvas.drawCircle(tip, 18 * s, Paint()..color = _cream.withValues(alpha: 0.35));
    canvas
      ..save()
      ..translate(tip.dx - 6 * s, tip.dy + 5 * s)
      ..scale(s)
      ..rotate(-12 * math.pi / 180);
    // Tasarımdaki el çizimi (Bot-Ogretici), işaret parmağının ucu (0, 0) civarında.
    final hand = Path()
      ..moveTo(0, 0)
      ..cubicTo(0, -9, 11, -9, 11, 0)
      ..lineTo(11, 18)
      ..cubicTo(15, -15, 23, -4, 23, 3)
      ..cubicTo(27, 0, 34, 2, 34, 8)
      ..cubicTo(38, 6, 44, 8, 44, 14)
      ..lineTo(44, 28)
      ..cubicTo(44, 42, 34, 50, 20, 50)
      ..lineTo(14, 50)
      ..cubicTo(4, 50, -2, 44, -6, 36)
      ..lineTo(-16, 18)
      ..cubicTo(-19, 12, -12, 8, -7, 12)
      ..lineTo(0, 18)
      ..close();
    canvas
      ..drawPath(hand, Paint()..color = const Color(0xFFFFFFFF))
      ..drawPath(
        hand,
        Paint()
          ..color = const Color(0xFF2B1E12)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5
          ..strokeJoin = StrokeJoin.round,
      )
      ..restore();
  }

  Offset _unit(Offset v) => v.distance == 0 ? const Offset(1, 0) : v / v.distance;

  /// Kırık çizgi üzerinde [t] (0–1) oranındaki nokta.
  Offset _along(List<Offset> points, double t) {
    var total = 0.0;
    for (var i = 1; i < points.length; i++) {
      total += (points[i] - points[i - 1]).distance;
    }
    var target = total * t;
    for (var i = 1; i < points.length; i++) {
      final segment = (points[i] - points[i - 1]).distance;
      if (target <= segment) return Offset.lerp(points[i - 1], points[i], segment == 0 ? 0 : target / segment)!;
      target -= segment;
    }
    return points.last;
  }

  @override
  bool shouldRepaint(_HandPainter old) => old.t != t || old.route != route;
}
