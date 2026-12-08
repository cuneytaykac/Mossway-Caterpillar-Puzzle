import 'package:material_ui/material_ui.dart';

import '../../theme/mw_colors.dart';

/// Koyu orman zemini ve kenarlardan taşan büyük yapraklar. Tasarımdaki
/// 390×844 çizim ekrana ölçeklenir.
class ForestBackground extends StatelessWidget {
  const ForestBackground({super.key, required this.child, this.color = MwColors.forest});

  final Widget child;
  final Color color;

  @override
  Widget build(BuildContext context) => ColoredBox(
        color: color,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const ExcludeSemantics(child: CustomPaint(painter: _ForestLeavesPainter())),
            child,
          ],
        ),
      );
}

class _ForestLeavesPainter extends CustomPainter {
  const _ForestLeavesPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 390, size.height / 844);
    final dark = Paint()..color = MwColors.decorLeaf;
    final light = Paint()..color = MwColors.decorLeafLight;
    final vein = Paint()
      ..color = MwColors.forest.withValues(alpha: 0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    final a = Path()
      ..moveTo(-80, 40)
      ..cubicTo(40, -20, 130, 70, 100, 170)
      ..cubicTo(10, 190, -60, 130, -80, 40)
      ..close();
    final b = Path()
      ..moveTo(470, 640)
      ..cubicTo(340, 600, 260, 720, 310, 840)
      ..cubicTo(420, 860, 480, 760, 470, 640)
      ..close();
    final c = Path()
      ..moveTo(430, 60)
      ..cubicTo(330, 30, 270, 120, 320, 190)
      ..cubicTo(400, 200, 450, 140, 430, 60)
      ..close();
    final d = Path()
      ..moveTo(-70, 700)
      ..cubicTo(30, 640, 110, 730, 70, 820)
      ..cubicTo(-10, 830, -70, 780, -70, 700)
      ..close();
    canvas
      ..drawPath(a, dark)
      ..drawPath(b, dark)
      ..drawPath(c, light)
      ..drawPath(d, light);
    canvas.drawPath(Path()..moveTo(-80, 40)..cubicTo(10, 90, 60, 130, 100, 170), vein);
    canvas.drawPath(Path()..moveTo(470, 640)..cubicTo(400, 700, 340, 770, 310, 840), vein);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
