import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/painting/path_effects.dart';
import '../../domain/garden.dart';
import '../butterfly_palettes.dart';

/// Bahçede tek yuva (tasarım: Bot-Bahce): kazanılan kelebek ya da kesik
/// çizgili boş yer, altında filiz ve etiket.
class GardenSlotView extends StatelessWidget {
  const GardenSlotView({super.key, required this.slot, required this.totalLevels});

  final GardenSlot slot;
  final int totalLevels;

  static const _labelInk = Color(0xFF5C4A36);

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final palette = butterflyPalettes[slot.index % butterflyPalettes.length];
    final name = strings.butterflyName(slot.index % butterflyPalettes.length);
    final reachable = slot.unlockLevel <= totalLevels;
    final label = slot.isOpen ? name : (reachable ? strings.level(slot.unlockLevel) : '…');

    return Semantics(
      label: slot.isOpen
          ? strings.butterflySemantic(name)
          : (reachable ? strings.lockedSlot(slot.unlockLevel) : null),
      // Yuva 84 birim: kelebek 48 + filiz 16 (6 birimi kelebeğin altına girer)
      // + etiket 20. Büyük yazı boyutunda taşmasın diye gerekirse küçülür.
      child: SizedBox(
        height: 84,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.bottomCenter,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: 48,
                child: Center(
                  child: SizedBox.square(
                    dimension: slot.isOpen ? 48 : 44,
                    child: CustomPaint(
                      painter: slot.isOpen
                          ? _ButterflyPainter(palette.upper, palette.lower)
                          : const _EmptySlotPainter(),
                    ),
                  ),
                ),
              ),
              // Filiz 22 birim çizilir ama 16 birim yer kaplar; üst 6 birimi
              // kelebeğin altına girer (tasarımdaki margin-top: -6px).
              const SizedBox(
                width: 40,
                height: 16,
                child: OverflowBox(
                  maxHeight: 22,
                  alignment: Alignment.bottomCenter,
                  child: SizedBox(
                    width: 40,
                    height: 22,
                    child: CustomPaint(painter: _SproutPainter()),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xE6FFF4DC),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  label,
                  maxLines: 1,
                  style: GoogleFonts.nunito(
                    fontSize: 12,
                    height: 16 / 12,
                    fontWeight: FontWeight.w900,
                    color: _labelInk,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Tasarımdaki dört kanat; -60..60 birimlik kutuda.
Path _wings() => Path()
  ..moveTo(-3, -4)
  ..cubicTo(-22, -40, -58, -38, -54, -10)
  ..cubicTo(-51, 8, -24, 10, -3, 2)
  ..close()
  ..moveTo(3, -4)
  ..cubicTo(22, -40, 58, -38, 54, -10)
  ..cubicTo(51, 8, 24, 10, 3, 2)
  ..close()
  ..moveTo(-3, 5)
  ..cubicTo(-24, 10, -40, 30, -28, 40)
  ..cubicTo(-16, 48, -6, 30, -3, 12)
  ..close()
  ..moveTo(3, 5)
  ..cubicTo(24, 10, 40, 30, 28, 40)
  ..cubicTo(16, 48, 6, 30, 3, 12)
  ..close();

class _ButterflyPainter extends CustomPainter {
  const _ButterflyPainter(this.upper, this.lower);

  final Color upper;
  final Color lower;

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..save()
      ..translate(size.width / 2, size.height / 2)
      ..scale(size.width / 120);
    final edge = Paint()
      ..color = const Color(0xFF2B1E12).withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    final upperWings = Path()
      ..moveTo(-3, -4)
      ..cubicTo(-22, -40, -58, -38, -54, -10)
      ..cubicTo(-51, 8, -24, 10, -3, 2)
      ..close()
      ..moveTo(3, -4)
      ..cubicTo(22, -40, 58, -38, 54, -10)
      ..cubicTo(51, 8, 24, 10, 3, 2)
      ..close();
    final lowerWings = Path()
      ..moveTo(-3, 5)
      ..cubicTo(-24, 10, -40, 30, -28, 40)
      ..cubicTo(-16, 48, -6, 30, -3, 12)
      ..close()
      ..moveTo(3, 5)
      ..cubicTo(24, 10, 40, 30, 28, 40)
      ..cubicTo(16, 48, 6, 30, 3, 12)
      ..close();
    canvas
      ..drawPath(upperWings, Paint()..color = upper)
      ..drawPath(upperWings, edge)
      ..drawPath(lowerWings, Paint()..color = lower)
      ..drawPath(lowerWings, edge)
      ..drawPath(
        Path()
          ..moveTo(-12, -14)
          ..cubicTo(-24, -30, -44, -30, -44, -14)
          ..moveTo(12, -14)
          ..cubicTo(24, -30, 44, -30, 44, -14),
        Paint()
          ..color = Colors.white.withValues(alpha: 0.5)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5
          ..strokeCap = StrokeCap.round,
      )
      ..drawPath(
        Path()
          ..moveTo(0, -20)
          ..cubicTo(5, -20, 6, -10, 5, 8)
          ..cubicTo(4, 30, -4, 30, -5, 8)
          ..cubicTo(-6, -10, -5, -20, 0, -20)
          ..close(),
        Paint()..color = const Color(0xFF3A2A1A),
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_ButterflyPainter old) => old.upper != upper || old.lower != lower;
}

class _EmptySlotPainter extends CustomPainter {
  const _EmptySlotPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..save()
      ..translate(size.width / 2, size.height / 2)
      ..scale(size.width / 120)
      ..drawPath(
        PathEffects.dashed(_wings(), 6, 7),
        Paint()
          ..color = const Color(0xFF7E6A4E)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5,
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_EmptySlotPainter old) => false;
}

class _SproutPainter extends CustomPainter {
  const _SproutPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF7E9461)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas
      ..drawLine(const Offset(20, 22), const Offset(20, 8), paint)
      ..drawPath(
        Path()
          ..moveTo(20, 14)
          ..cubicTo(12, 10, 8, 14, 6, 18)
          ..moveTo(20, 12)
          ..cubicTo(28, 8, 32, 12, 34, 16),
        paint,
      );
  }

  @override
  bool shouldRepaint(_SproutPainter old) => false;
}
