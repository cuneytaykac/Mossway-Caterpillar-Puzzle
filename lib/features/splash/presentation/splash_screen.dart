import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/animation/pulse_provider.dart';
import '../../../core/app_info.dart';
import '../../../core/l10n/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/mw_colors.dart';
import '../../../core/theme/mw_text.dart';
import '../../../core/widgets/mw/forest_background.dart';
import '../../../core/widgets/mw/hero_caterpillar.dart';
import '../../garden/domain/species.dart';
import '../../garden/presentation/widgets/butterfly_art.dart';
import '../../level/level_providers.dart';

/// Bölümler yüklenip en az kısa bir süre geçince tamamlanır.
final _splashReadyProvider = FutureProvider.autoDispose<void>((ref) async {
  await Future.wait<Object?>([
    ref.watch(levelPackProvider.future),
    Future<void>.delayed(const Duration(milliseconds: 1600)),
  ]);
});

/// Açılış ekranı: logo, yaprağın üstünde zıplayan tırtıl, uçuşan kelebekler.
/// Hazır olunca ana ekrana geçer.
class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(_splashReadyProvider, (_, next) {
      // Yükleme hata verse de ana ekran kendi hata mesajını gösterir.
      if (next is AsyncData || next is AsyncError) context.go(AppRoutes.home);
    });
    final strings = context.strings;
    return Scaffold(
      backgroundColor: MwColors.forest,
      body: ForestBackground(
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 90),
              Transform.rotate(
                angle: -4 * math.pi / 180,
                child: Text(
                  AppInfo.name,
                  style: MwText.display(76, color: MwColors.lime).copyWith(
                    letterSpacing: -1,
                    shadows: const [Shadow(color: MwColors.ink, offset: Offset(0, 7))],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Transform.rotate(
                angle: 2 * math.pi / 180,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                  decoration: BoxDecoration(
                    color: MwColors.sun,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: MwColors.ink, width: 3),
                    boxShadow: const [BoxShadow(color: MwColors.ink, offset: Offset(0, 4))],
                  ),
                  child: Text(strings.subtitle.toUpperCase(), style: MwText.chip.copyWith(fontSize: 14, letterSpacing: 2.5)),
                ),
              ),
              const Expanded(child: _Scene()),
              const _LeafLoader(),
              const SizedBox(height: 14),
              Text(strings.loading, style: MwText.body(14, color: MwColors.mossText)),
              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }
}

class _Scene extends ConsumerWidget {
  const _Scene();

  static const _period = Duration(milliseconds: 2400);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tick = ref.watch(pulseProvider(_period)).value ?? 0;
    return TweenAnimationBuilder<double>(
      key: ValueKey(tick),
      tween: Tween(begin: 0, end: 1),
      duration: _period,
      builder: (context, t, _) {
        final wave = math.sin(t * 2 * math.pi);
        return Center(
          child: SizedBox(
            width: 330,
            height: 280,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                const Positioned(left: 0, top: 80, child: _BigLeaf()),
                Positioned(left: 30, top: 30 - 6 * wave.abs(), child: const HeroCaterpillar(width: 270)),
                Positioned(
                  right: -8,
                  top: -30 + 10 * wave,
                  child: Transform.rotate(
                    angle: 14 * math.pi / 180,
                    child: const ButterflyArt(species: Species.monarch, width: 70, flap: Duration(milliseconds: 700)),
                  ),
                ),
                Positioned(
                  left: 0,
                  top: -60 - 10 * wave,
                  child: Transform.rotate(
                    angle: -12 * math.pi / 180,
                    child: const ButterflyArt(species: Species.blueMorpho, width: 54, flap: Duration(milliseconds: 600)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _BigLeaf extends StatelessWidget {
  const _BigLeaf();

  @override
  Widget build(BuildContext context) =>
      const ExcludeSemantics(child: CustomPaint(size: Size(330, 200), painter: _BigLeafPainter()));
}

class _BigLeafPainter extends CustomPainter {
  const _BigLeafPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final leaf = Path()
      ..moveTo(14, 150)
      ..cubicTo(60, 40, 220, 10, 316, 40)
      ..cubicTo(300, 130, 200, 196, 60, 186)
      ..cubicTo(40, 182, 22, 170, 14, 150)
      ..close();
    Paint line(Color c, double w) => Paint()
      ..color = c
      ..style = PaintingStyle.stroke
      ..strokeWidth = w
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas
      ..drawPath(leaf.shift(const Offset(4, 8)), Paint()..color = MwColors.forestDeep)
      ..drawPath(leaf, Paint()..color = const Color(0xFF5FB548))
      ..drawPath(leaf, line(MwColors.ink, 4))
      ..drawPath(
          Path()
            ..moveTo(30, 160)
            ..cubicTo(110, 110, 210, 70, 306, 44),
          line(const Color(0xFF2F7A2E), 5));
    final vein = line(const Color(0xFF2F7A2E), 3);
    for (final v in const [
      [110.0, 118.0, 104.0, 78.0], [160.0, 96.0, 156.0, 52.0], [210.0, 76.0, 210.0, 42.0], [260.0, 58.0, 264.0, 38.0],
      [110.0, 118.0, 130.0, 164.0], [160.0, 96.0, 186.0, 146.0], [210.0, 76.0, 240.0, 120.0], [260.0, 58.0, 286.0, 88.0],
    ]) {
      canvas.drawLine(Offset(v[0], v[1]), Offset(v[2], v[3]), vein);
    }
    canvas
      ..drawPath(
          Path()
            ..moveTo(60, 120)
            ..cubicTo(90, 84, 140, 60, 190, 46),
          line(MwColors.lime.withValues(alpha: 0.6), 5))
      ..drawPath(
          Path()
            ..moveTo(14, 150)
            ..cubicTo(4, 166, -2, 180, -2, 196),
          line(MwColors.ink, 5));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Sırayla büyüyüp sönen üç yaprak.
class _LeafLoader extends ConsumerWidget {
  const _LeafLoader();

  static const _period = Duration(milliseconds: 1200);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tick = ref.watch(pulseProvider(_period)).value ?? 0;
    return Semantics(
      label: context.strings.loading,
      child: TweenAnimationBuilder<double>(
        key: ValueKey(tick),
        tween: Tween(begin: 0, end: 1),
        duration: _period,
        builder: (context, t, _) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < 3; i++)
              Builder(builder: (context) {
                final phase = (t - i * 0.17) % 1;
                final k = 0.5 - 0.5 * math.cos(phase * 2 * math.pi);
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Opacity(
                    opacity: 0.4 + 0.6 * k,
                    child: Transform.scale(
                      scale: 0.7 + 0.3 * k,
                      child: Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          color: MwColors.lime,
                          border: Border.all(color: MwColors.ink, width: 2.5),
                          borderRadius: const BorderRadius.only(topLeft: Radius.circular(11), bottomRight: Radius.circular(11)),
                        ),
                      ),
                    ),
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}
