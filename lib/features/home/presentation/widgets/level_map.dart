import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/animation/pulse_provider.dart';
import '../../../../core/l10n/app_strings.dart';
import '../../../../core/theme/mw_colors.dart';
import '../../../../core/theme/mw_text.dart';
import '../../../../core/widgets/mw/hero_caterpillar.dart';
import '../../../../core/widgets/mw/mini_butterfly.dart';
import '../../../progress/domain/progress.dart';

/// Haritanın kaydırma denetleyicisi; ilk konum oynanacak bölümü gösterir.
/// Ekran durum tutmasın diye Riverpod'da yaşar ve ekranla birlikte atılır.
final _mapScrollProvider = Provider.autoDispose.family<ScrollController, double>((ref, initial) {
  final controller = ScrollController(initialScrollOffset: initial);
  ref.onDispose(controller.dispose);
  return controller;
});

/// Bölüm haritası: aşağıdan yukarı kıvrılan yaprak yolu ve bölüm düğümleri.
/// Bitmiş bölümler yeşil, oynanacak bölüm büyük ve sarı (üstünde tırtıl),
/// kilitliler koyu; kelebek getiren bölümler mor rozetle işaretli.
class LevelMap extends ConsumerWidget {
  const LevelMap({
    super.key,
    required this.levelCount,
    required this.currentLevel,
    required this.highestCompleted,
    required this.onOpen,
    this.bottomInset = 190,
    this.topInset = 120,
  });

  final int levelCount;
  final int currentLevel;
  final int highestCompleted;
  final ValueChanged<int> onOpen;

  /// Alttaki buton çubuğu ve üstteki sayaçlar için boş bırakılan alan.
  final double bottomInset;
  final double topInset;

  static const _spacing = 108.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = bottomInset + (levelCount - 1) * _spacing + topInset;
        Offset centerOf(int level) => Offset(
              width / 2 + width * 0.26 * math.sin(level * 1.05),
              height - bottomInset - (level - 1) * _spacing,
            );
        // Oynanacak bölüm ekranın alt üçte birinde dursun.
        final focusFromBottom = bottomInset + (currentLevel - 1) * _spacing;
        final initial = math.max(0.0, focusFromBottom - constraints.maxHeight * 0.4);
        final controller = ref.watch(_mapScrollProvider(initial));
        return SingleChildScrollView(
          controller: controller,
          reverse: true,
          child: SizedBox(
            width: width,
            height: height,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(
                  child: ExcludeSemantics(
                    child: CustomPaint(
                      painter: _TrailPainter([for (var i = 1; i <= levelCount; i++) centerOf(i)]),
                    ),
                  ),
                ),
                for (var level = levelCount; level >= 1; level--)
                  if (level != currentLevel) _positioned(context, centerOf(level), level, width),
                // Oynanacak bölüm en üstte çizilir; tırtıl komşu düğümlerin önünde kalsın.
                if (currentLevel >= 1 && currentLevel <= levelCount)
                  _positioned(context, centerOf(currentLevel), currentLevel, width),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _positioned(BuildContext context, Offset c, int level, double width) {
    final isCurrent = level == currentLevel;
    final isDone = level <= highestCompleted && !isCurrent;
    final earns = Progress.earnsButterfly(level);
    final Widget node;
    final Size size;
    if (isCurrent) {
      size = const Size(96, 96);
      node = _CurrentNode(level: level, earnsButterfly: earns, flip: c.dx < width / 2);
    } else if (!isDone && earns) {
      size = const Size(78, 78);
      node = _ButterflyNode(level: level);
    } else {
      size = const Size(52, 52);
      node = _RoundNode(level: level, done: isDone, earnsButterfly: earns);
    }
    final tappable = isCurrent || isDone;
    return Positioned(
      left: c.dx - size.width / 2,
      top: c.dy - size.height / 2,
      width: size.width,
      height: size.height,
      child: Semantics(
        button: tappable,
        label: context.strings.level(level),
        child: GestureDetector(
          onTap: tappable ? () => onOpen(level) : null,
          behavior: HitTestBehavior.opaque,
          child: node,
        ),
      ),
    );
  }
}

class _RoundNode extends StatelessWidget {
  const _RoundNode({required this.level, required this.done, required this.earnsButterfly});

  final int level;
  final bool done;
  final bool earnsButterfly;

  @override
  Widget build(BuildContext context) => Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: done ? MwColors.lime : MwColors.panel,
              border: Border.all(color: done ? MwColors.ink : MwColors.moss, width: 3),
            ),
            child: Text('$level',
                style: MwText.body(18, weight: FontWeight.w800, color: done ? MwColors.ink : MwColors.mossText, height: 1)),
          ),
          if (done && earnsButterfly)
            const Positioned(right: -10, top: -8, child: MiniButterfly(width: 24)),
        ],
      );
}

/// Kelebek getiren, henüz oynanmamış bölüm: eğik mor rozet.
class _ButterflyNode extends StatelessWidget {
  const _ButterflyNode({required this.level});

  final int level;

  @override
  Widget build(BuildContext context) => Transform.rotate(
        angle: 6 * math.pi / 180,
        child: Container(
          decoration: BoxDecoration(
            color: MwColors.purple,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: MwColors.ink, width: 4),
            boxShadow: const [BoxShadow(color: MwColors.ink, offset: Offset(0, 5))],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const MiniButterfly(width: 36),
              const SizedBox(height: 2),
              Text('$level', style: MwText.body(12, weight: FontWeight.w800, color: MwColors.purpleText, height: 1)),
            ],
          ),
        ),
      );
}

/// Oynanacak bölüm: sarı büyük düğüm, dışa yayılan halka, üstünde zıplayan tırtıl.
class _CurrentNode extends ConsumerWidget {
  const _CurrentNode({required this.level, required this.earnsButterfly, required this.flip});

  final int level;
  final bool earnsButterfly;

  /// Düğüm ekranın solundaysa tırtıl sağ tarafa, aynalanmış olarak oturur.
  final bool flip;

  static const _period = Duration(milliseconds: 1600);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tick = ref.watch(pulseProvider(_period)).value ?? 0;
    return TweenAnimationBuilder<double>(
      key: ValueKey(tick),
      tween: Tween(begin: 0, end: 1),
      duration: _period,
      builder: (context, t, _) {
        final bob = -6 * math.sin(t * math.pi);
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: Transform.scale(
                scale: 1 + 0.7 * t,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: MwColors.sun.withValues(alpha: 0.9 * (1 - t)), width: 4),
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: Container(
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: MwColors.sun,
                  border: Border.fromBorderSide(BorderSide(color: MwColors.ink, width: 4)),
                  boxShadow: [BoxShadow(color: MwColors.ink, offset: Offset(0, 6))],
                ),
                child: Text('$level', style: MwText.display(42, color: MwColors.ink)),
              ),
            ),
            Positioned(
              left: flip ? 50 : -104,
              top: -66 + bob,
              child: flip
                  ? Transform.flip(flipX: true, child: const HeroCaterpillar(width: 150))
                  : const HeroCaterpillar(width: 150),
            ),
            if (earnsButterfly)
              Positioned(
                left: flip ? -16 : null,
                right: flip ? null : -16,
                top: 12,
                child: Transform.rotate(
                  angle: 10 * math.pi / 180,
                  child: Container(
                    width: 40,
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: MwColors.purple,
                      shape: BoxShape.circle,
                      border: Border.all(color: MwColors.ink, width: 3),
                    ),
                    child: const MiniButterfly(width: 24),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Düğümleri birleştiren koyu yol ve üstündeki noktalı iz.
class _TrailPainter extends CustomPainter {
  _TrailPainter(this.points);

  final List<Offset> points;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;
    final path = Path()..moveTo(points.first.dx, points.first.dy);
    // Catmull-Rom → kübik Bezier: düğümlerden geçen yumuşak eğri.
    for (var i = 0; i < points.length - 1; i++) {
      final p0 = points[math.max(0, i - 1)];
      final p1 = points[i];
      final p2 = points[i + 1];
      final p3 = points[math.min(points.length - 1, i + 2)];
      final c1 = p1 + (p2 - p0) / 6;
      final c2 = p2 - (p3 - p1) / 6;
      path.cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, p2.dx, p2.dy);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = MwColors.forestDeep
        ..style = PaintingStyle.stroke
        ..strokeWidth = 34
        ..strokeCap = StrokeCap.round,
    );
    final dots = Paint()..color = MwColors.moss;
    for (final metric in path.computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += 16) {
        final t = metric.getTangentForOffset(d);
        if (t != null) canvas.drawCircle(t.position, 3, dots);
      }
    }
  }

  @override
  bool shouldRepaint(_TrailPainter old) => old.points.length != points.length || old.points.first != points.first;
}
