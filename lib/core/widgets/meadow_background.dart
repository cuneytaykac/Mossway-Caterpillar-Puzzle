import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Menü ekranlarının çayır zemini (tasarım: Ana ekran). 390×844 tasarımından
/// ekran boyutuna ölçeklenir: üç tepe katmanı ve ot tutamları.
class MeadowBackground extends StatelessWidget {
  const MeadowBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.meadow100,
      child: Stack(
        children: [
          const Positioned.fill(child: CustomPaint(painter: _MeadowPainter())),
          Positioned.fill(child: child),
        ],
      ),
    );
  }
}

class _MeadowPainter extends CustomPainter {
  const _MeadowPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..save()
      ..scale(size.width / 390, size.height / 844);

    Path hill(double y0, List<double> c1, List<double> c2) => Path()
      ..moveTo(0, y0)
      ..cubicTo(c1[0], c1[1], c1[2], c1[3], c1[4], c1[5])
      ..cubicTo(c2[0], c2[1], c2[2], c2[3], c2[4], c2[5])
      ..lineTo(390, 844)
      ..lineTo(0, 844)
      ..close();

    canvas
      ..drawPath(hill(330, [90, 305, 170, 320, 240, 302], [310, 286, 355, 295, 390, 288]),
          Paint()..color = AppColors.meadow200)
      ..drawPath(hill(560, [80, 540, 160, 556, 250, 538], [320, 524, 362, 532, 390, 526]),
          Paint()..color = AppColors.meadow300)
      ..drawPath(hill(730, [90, 716, 180, 730, 262, 716], [322, 706, 362, 712, 390, 708]),
          Paint()..color = AppColors.meadow400);

    final grass = Paint()
      ..color = const Color(0xFF8E9C70).withValues(alpha: 0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    final tufts = Path()
      ..moveTo(40, 500)
      ..cubicTo(40, 486, 42, 476, 46, 468)
      ..moveTo(46, 480)
      ..cubicTo(52, 476, 56, 470, 56, 464)
      ..moveTo(42, 488)
      ..cubicTo(36, 484, 32, 478, 32, 472)
      ..moveTo(336, 680)
      ..cubicTo(336, 666, 338, 656, 342, 648)
      ..moveTo(342, 660)
      ..cubicTo(348, 656, 352, 650, 352, 644)
      ..moveTo(120, 800)
      ..cubicTo(120, 786, 122, 776, 126, 768)
      ..moveTo(126, 780)
      ..cubicTo(132, 776, 136, 770, 136, 764);
    canvas
      ..drawPath(tufts, grass)
      ..restore();
  }

  @override
  bool shouldRepaint(_MeadowPainter oldDelegate) => false;
}
