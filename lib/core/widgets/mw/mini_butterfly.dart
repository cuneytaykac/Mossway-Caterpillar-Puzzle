import 'package:material_ui/material_ui.dart';

import '../../theme/mw_colors.dart';

/// Rozetlerde ve haritada kullanılan küçük, sade kelebek işareti.
class MiniButterfly extends StatelessWidget {
  const MiniButterfly({
    super.key,
    this.width = 34,
    this.upper = MwColors.berry,
    this.lower = MwColors.sun,
    this.outline = MwColors.ink,
  });

  final double width;
  final Color upper;
  final Color lower;

  /// `null` ise konturu olmayan siluet çizilir.
  final Color? outline;

  /// Kilitli yuvalar için tek renkli siluet.
  const MiniButterfly.silhouette({super.key, this.width = 38, Color color = const Color(0xFF1E5A44)})
      : upper = color,
        lower = color,
        outline = null;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
        child: CustomPaint(
          size: Size(width, width * 28 / 34),
          painter: _MiniButterflyPainter(upper, lower, outline),
        ),
      );
}

class _MiniButterflyPainter extends CustomPainter {
  _MiniButterflyPainter(this.upper, this.lower, this.outline);

  final Color upper;
  final Color lower;
  final Color? outline;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 34);
    final ul = Path()
      ..moveTo(17, 14)
      ..cubicTo(8, 0, 0, 4, 3, 12)
      ..cubicTo(5, 17, 12, 16, 17, 14)
      ..close();
    final ur = Path()
      ..moveTo(17, 14)
      ..cubicTo(26, 0, 34, 4, 31, 12)
      ..cubicTo(29, 17, 22, 16, 17, 14)
      ..close();
    final ll = Path()
      ..moveTo(17, 14)
      ..cubicTo(10, 18, 8, 26, 13, 26)
      ..cubicTo(16, 26, 17, 20, 17, 14)
      ..close();
    final lr = Path()
      ..moveTo(17, 14)
      ..cubicTo(24, 18, 26, 26, 21, 26)
      ..cubicTo(18, 26, 17, 20, 17, 14)
      ..close();
    for (final (p, c) in [(ul, upper), (ur, upper), (ll, lower), (lr, lower)]) {
      canvas.drawPath(p, Paint()..color = c);
      if (outline != null) {
        canvas.drawPath(
          p,
          Paint()
            ..color = outline!
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.5
            ..strokeJoin = StrokeJoin.round,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_MiniButterflyPainter old) =>
      old.upper != upper || old.lower != lower || old.outline != outline;
}
