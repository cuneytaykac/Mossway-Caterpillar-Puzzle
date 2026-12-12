import 'package:material_ui/material_ui.dart';

import '../../painting/svg_path.dart';
import '../../theme/mw_colors.dart';

/// Sayaçlarda kullanılan küçük yaprak işareti. Tahtadaki yaprakla aynı
/// biçim: sivri uç, orta damar ve iki yan damar — karesel bir leke yerine
/// gerçekten yaprak gibi okunur.
class LeafMark extends StatelessWidget {
  const LeafMark({super.key, this.size = 26, this.color = MwColors.lime, this.outlined = false});

  final double size;
  final Color color;

  /// Açık zeminde kullanılırken koyu kontur ekler.
  final bool outlined;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
        child: SizedBox.square(
          dimension: size,
          child: CustomPaint(painter: _LeafPainter(color: color, outlined: outlined)),
        ),
      );
}

class _LeafPainter extends CustomPainter {
  const _LeafPainter({required this.color, required this.outlined});

  final Color color;
  final bool outlined;

  /// Tahtadaki yaprakla aynı gövde (40×40 kutuda çizilmiştir).
  static const _body = 'M20 1 C35 8 37 25 20 38 C3 25 5 8 20 1Z';
  static const _veins = 'M20 7 V34 M20 15 l7 -5 M20 15 l-7 -5 M20 24 l8 -5 M20 24 l-8 -5';

  @override
  void paint(Canvas canvas, Size size) {
    final unit = size.width / 40;
    canvas
      ..save()
      // Hafif eğik durur; dümdüz duran yaprak cansız görünüyor.
      ..translate(size.width / 2, size.height / 2)
      ..rotate(-0.18)
      ..translate(-size.width / 2, -size.height / 2)
      ..scale(unit);
    final body = SvgPath.parse(_body);
    canvas.drawPath(body, Paint()..color = color);
    if (outlined) {
      canvas.drawPath(
        body,
        Paint()
          ..color = MwColors.ink
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.6
          ..strokeJoin = StrokeJoin.round,
      );
    }
    canvas.drawPath(
      SvgPath.parse(_veins),
      Paint()
        ..color = MwColors.limeDeep.withValues(alpha: outlined ? 0.9 : 0.55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_LeafPainter old) => old.color != color || old.outlined != outlined;
}

/// Orman zemininde koyu hap biçimli sayaç (yaprak, kelebek).
class MwCounter extends StatelessWidget {
  const MwCounter({super.key, required this.leading, required this.value, required this.semanticLabel});

  final Widget leading;
  final String value;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) => Semantics(
        label: semanticLabel,
        excludeSemantics: true,
        child: Container(
          height: 40,
          padding: const EdgeInsets.only(left: 6, right: 14),
          decoration: BoxDecoration(color: MwColors.forestDeep, borderRadius: BorderRadius.circular(20)),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              leading,
              const SizedBox(width: 8),
              Text(value,
                  style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 17, color: MwColors.white)),
            ],
          ),
        ),
      );
}
