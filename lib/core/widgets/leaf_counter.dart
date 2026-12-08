import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../l10n/app_strings.dart';
import '../theme/app_colors.dart';
import 'pebble.dart';

/// Sağ üstteki yaprak sayacı: bitirilen bölümlerde yenen toplam yaprak.
class LeafCounter extends StatelessWidget {
  const LeafCounter({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Pebble(
      face: AppColors.paper,
      edge: AppColors.paperEdge,
      edgeDepth: 4,
      variantB: true,
      height: 44,
      padding: const EdgeInsets.fromLTRB(10, 0, 14, 0),
      semanticLabel: context.strings.leavesEatenLabel(count),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const LeafIcon(),
          const SizedBox(width: 6),
          Text(
            '$count',
            style: GoogleFonts.fraunces(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.ink),
          ),
        ],
      ),
    );
  }
}

/// Küçük yaprak simgesi (sayaçta ve ödül notunda).
class LeafIcon extends StatelessWidget {
  const LeafIcon({super.key, this.size = 22});

  final double size;

  @override
  Widget build(BuildContext context) =>
      SizedBox.square(dimension: size, child: const CustomPaint(painter: _LeafIconPainter()));
}

class _LeafIconPainter extends CustomPainter {
  const _LeafIconPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..save()
      ..scale(size.width / 24);
    final leaf = Path()
      ..moveTo(4, 20)
      ..cubicTo(4, 10, 11, 3, 21, 3)
      ..cubicTo(21, 13, 14, 20, 4, 20)
      ..close();
    const stem = Color(0xFF3C8526);
    canvas
      ..drawPath(leaf, Paint()..color = const Color(0xFFA9BC88))
      ..drawPath(
        leaf,
        Paint()
          ..color = stem
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      )
      ..drawLine(
        const Offset(4, 20),
        const Offset(14, 10),
        Paint()
          ..color = stem
          ..strokeWidth = 1.8
          ..strokeCap = StrokeCap.round,
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_LeafIconPainter oldDelegate) => false;
}
