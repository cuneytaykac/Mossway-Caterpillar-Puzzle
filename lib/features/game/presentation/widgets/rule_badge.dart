import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/mw_colors.dart';
import '../../../level/domain/cell.dart';
import '../../../level/domain/level.dart';
import 'board_painter.dart';

/// Bir kuralın simgesi: oyun tahtasındaki rozetin aynısı. Çit için küçük bir
/// çit parçası, kütük tüneli için kesit, kaygan ve kıvrık için tahta rozeti.
/// Tek yerde durur ki tahtadaki çizim değişince her yerde aynı değişsin.
class RuleBadge extends StatelessWidget {
  const RuleBadge({super.key, required this.rule, this.size = 40});

  final LevelRule rule;
  final double size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
        child: SizedBox.square(
          dimension: size,
          child: CustomPaint(painter: RuleBadgePainter(rule)),
        ),
      );
}

/// [RuleBadge]'in boyacısı; tahta çizimleriyle aynı kaynaktan beslenir.
class RuleBadgePainter extends CustomPainter {
  const RuleBadgePainter(this.rule);

  final LevelRule rule;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final r = size.width / 2;
    switch (rule) {
      case LevelRule.tunnel:
        BoardPainter.paintTunnelEnd(canvas, center, r * 0.78, 0);
      case LevelRule.walls:
        _fence(canvas, center, r);
      case LevelRule.slip:
      case LevelRule.curl:
        BoardPainter.paintMarkBadge(canvas, _probe(rule), const Cell(1, 1), center, r * 0.9);
      case LevelRule.numbers:
        break;
    }
  }

  /// Rozet çizimleri bir [Level] üstünden çalışır; en küçük geçerli tahta.
  ///
  /// Küme değişmezleri sabit değil: [Cell] değer eşitliği için `==` geçersiz
  /// kıldığından sabit kümeye eleman olamaz; eleman sabit, küme değil.
  static Level _probe(LevelRule rule) => Level(
        id: 0,
        size: 3,
        numbers: const [Cell(0, 0), Cell(2, 2)],
        solution: const [],
        slip: rule == LevelRule.slip ? {const Cell(1, 1)} : const {},
        curl: rule == LevelRule.curl ? {const Cell(1, 1)} : const {},
      );

  static void _fence(Canvas canvas, Offset center, double r) {
    final outline = Paint()
      ..color = MwColors.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;
    final rail = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: r * 1.7, height: r * 0.45),
      Radius.circular(r * 0.22),
    );
    canvas
      ..drawRRect(rail, Paint()..color = MwColors.fence)
      ..drawRRect(rail, outline);
    for (final dx in [-r * 0.85, r * 0.85]) {
      canvas
        ..drawCircle(center + Offset(dx, 0), r * 0.3, Paint()..color = MwColors.fencePost)
        ..drawCircle(center + Offset(dx, 0), r * 0.3, outline);
    }
  }

  @override
  bool shouldRepaint(RuleBadgePainter old) => old.rule != rule;
}
