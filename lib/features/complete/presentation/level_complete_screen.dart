import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/animation/pulse_provider.dart';
import '../../../core/l10n/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../region/region_providers.dart';
import '../../../core/theme/mw_colors.dart';
import '../../../core/theme/mw_text.dart';
import '../../../core/widgets/mw/hero_caterpillar.dart';
import '../../../core/widgets/mw/leaf_mark.dart';
import '../../../core/widgets/mw/mw_button.dart';
import '../../garden/domain/species.dart';
import '../../garden/presentation/species_text.dart';
import '../../garden/presentation/widgets/butterfly_art.dart';
import '../../progress/domain/progress.dart';
import 'level_complete_view_model.dart';
import 'state/level_complete_state.dart';

/// Bölüm tamam ekranı: dönen ışınlar, konfeti, kozadan çıkan kelebek ve ödüller.
class LevelCompleteScreen extends ConsumerWidget {
  const LevelCompleteScreen({super.key, required this.levelId});

  final int levelId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(levelCompleteViewModelProvider(levelId));
    return Scaffold(
      backgroundColor: MwColors.purple,
      body: Stack(
        fit: StackFit.expand,
        children: [
          const _Rays(),
          const ExcludeSemantics(child: CustomPaint(painter: _ConfettiPainter())),
          SafeArea(
            child: switch (summary) {
              AsyncData(:final value) => _CompleteBody(state: value),
              AsyncError() => Center(
                  child: TextButton(
                    onPressed: () => context.go(AppRoutes.home),
                    child: Text(context.strings.home, style: MwText.body(16, color: MwColors.sun)),
                  ),
                ),
              _ => const Center(child: CircularProgressIndicator(color: MwColors.sun)),
            },
          ),
        ],
      ),
    );
  }
}

class _CompleteBody extends ConsumerWidget {
  const _CompleteBody({required this.state});

  final LevelCompleteState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final id = state.level.id;
    final tier = state.level.tier;
    final species = Species.ofIndex(id ~/ Progress.levelsPerButterfly - 1);
    final speciesName = SpeciesText.name(context, species);
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 36, 22, 22),
      child: Column(
        children: [
          Transform.rotate(
            angle: -4 * math.pi / 180,
            child: FittedBox(
              child: Text(
                '${strings.fieldCleared}!',
                style: MwText.display(52, color: MwColors.sun).copyWith(
                  shadows: const [Shadow(color: MwColors.ink, offset: Offset(0, 6))],
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text('${strings.levelComplete(id)} · ${strings.difficulty(tier)}',
              style: MwText.body(17, weight: FontWeight.w800, color: MwColors.purpleText)),
          Expanded(
            child: Center(
              child: state.earnedButterfly
                  ? _Emergence(species: species, label: speciesName, tag: strings.newSpecies(speciesName))
                  : const _HappyCaterpillar(),
            ),
          ),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 10,
            runSpacing: 10,
            children: [
              _Chip(leading: const LeafMark(size: 24), text: strings.plusLeaves(state.leavesGained)),
              if (state.earnedButterfly)
                _Chip(
                  leading: Container(
                    width: 24,
                    height: 24,
                    decoration: const BoxDecoration(color: MwColors.berry, shape: BoxShape.circle),
                  ),
                  text: strings.plusButterfly,
                )
              else
                _Chip(text: strings.levelsToButterfly(state.levelsToNextButterfly)),
            ],
          ),
          const SizedBox(height: 14),
          _GardenBar(filled: state.butterflies, slots: state.gardenSlots),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            child: MwButton(
              label: state.isLast ? strings.home : strings.continueLabel,
              caption: state.isLast ? strings.allLevelsDone : strings.level(id + 1),
              onPressed: () => context.go(_next(ref, state.isLast, id)),
            ),
          ),
          TextButton(
            onPressed: () => context.go(AppRoutes.garden),
            child: Text(strings.goToGarden, style: MwText.body(16, weight: FontWeight.w800)),
          ),
        ],
      ),
    );
  }
}

/// Kozadan çıkıp büyüyerek yerine konan, sonra kanat çırpmaya devam eden kelebek.
/// Devam adresi: bu bölüm yeni bir bölge açtıysa önce bölge duyurusu,
/// yoksa doğrudan sıradaki bölüm.
String _next(WidgetRef ref, bool isLast, int id) {
  if (isLast) return AppRoutes.home;
  final opened = ref.read(openedRegionProvider(id));
  return opened == null ? AppRoutes.level(id + 1) : AppRoutes.region(opened.index);
}

class _Emergence extends StatelessWidget {
  const _Emergence({required this.species, required this.label, required this.tag});

  final Species species;
  final String label;
  final String tag;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: 290,
        height: 260,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 1400),
          curve: Curves.easeOutBack,
          builder: (context, t, _) => Stack(
            clipBehavior: Clip.none,
            children: [
              const Positioned(left: 30, top: 130, child: _Cocoon()),
              Positioned(
                left: 25 + 10 * (1 - t),
                top: 120 * (1 - t),
                child: Transform.rotate(
                  angle: -8 * math.pi / 180,
                  child: Transform.scale(
                    scale: 0.25 + 0.75 * t,
                    child: ButterflyArt(
                      species: species,
                      width: 240,
                      flap: const Duration(milliseconds: 550),
                      semanticLabel: label,
                    ),
                  ),
                ),
              ),
              Positioned(
                right: -4,
                top: 160,
                child: Opacity(
                  opacity: math.min(1.0, math.max(0.0, t)),
                  child: Transform.rotate(
                    angle: 6 * math.pi / 180,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: MwColors.cream,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: MwColors.ink, width: 2.5),
                      ),
                      child: Text(tag, style: MwText.body(13, weight: FontWeight.w800, color: MwColors.ink)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
}

/// Kelebek gelmeyen bölümlerde: yaprağın üstünde mutlu tırtıl.
class _HappyCaterpillar extends StatelessWidget {
  const _HappyCaterpillar();

  @override
  Widget build(BuildContext context) => const HeroCaterpillar(width: 230);
}

class _Cocoon extends StatelessWidget {
  const _Cocoon();

  @override
  Widget build(BuildContext context) =>
      const ExcludeSemantics(child: CustomPaint(size: Size(60, 110), painter: _CocoonPainter()));
}

class _CocoonPainter extends CustomPainter {
  const _CocoonPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final ink = Paint()
      ..color = MwColors.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(
        Path()
          ..moveTo(40, 8)
          ..cubicTo(36, -6, 42, -14, 50, -16),
        Paint()
          ..color = const Color(0xFF5A3A1E)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..strokeCap = StrokeCap.round);
    final shell = Path()
      ..moveTo(28, 98)
      ..cubicTo(8, 48, 28, 18, 48, 28)
      ..cubicTo(68, 38, 58, 88, 28, 98)
      ..close();
    canvas
      ..drawOval(Rect.fromCenter(center: const Offset(40, 102), width: 100, height: 16), Paint()..color = const Color(0x402A1606))
      ..drawPath(shell, Paint()..color = const Color(0xFFC89A5B))
      ..drawPath(shell, ink)
      ..drawPath(
          Path()
            ..moveTo(34, 82)
            ..quadraticBezierTo(42, 64, 44, 40),
          ink..strokeWidth = 2.5);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _Chip extends StatelessWidget {
  const _Chip({required this.text, this.leading});

  final String text;
  final Widget? leading;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(color: MwColors.ink, borderRadius: BorderRadius.circular(18)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (leading != null) ...[leading!, const SizedBox(width: 8)],
            Text(text, style: MwText.body(17, weight: FontWeight.w800)),
          ],
        ),
      );
}

class _GardenBar extends StatelessWidget {
  const _GardenBar({required this.filled, required this.slots});

  final int filled;
  final int slots;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    return Semantics(
      label: strings.garden(filled, slots),
      excludeSemantics: true,
      child: SizedBox(
        width: 220,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(strings.butterflyGarden, style: MwText.body(13, color: MwColors.purpleText)),
                Text('$filled/$slots', style: MwText.body(13, color: MwColors.purpleText)),
              ],
            ),
            const SizedBox(height: 5),
            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: LinearProgressIndicator(
                value: slots == 0 ? 0 : filled / slots,
                minHeight: 10,
                color: MwColors.berry,
                backgroundColor: const Color(0xFF3E1C5E),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Arkada yavaşça dönen mor ışınlar.
class _Rays extends ConsumerWidget {
  const _Rays();

  static const _turn = Duration(seconds: 40);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tick = ref.watch(pulseProvider(_turn)).value ?? 0;
    return ExcludeSemantics(
      child: TweenAnimationBuilder<double>(
        key: ValueKey(tick),
        tween: Tween(begin: 0, end: 1),
        duration: _turn,
        builder: (context, t, _) => CustomPaint(painter: _RaysPainter(t * 2 * math.pi)),
      ),
    );
  }
}

class _RaysPainter extends CustomPainter {
  _RaysPainter(this.angle);

  final double angle;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.33);
    final r = size.longestSide;
    final paint = Paint()..color = MwColors.purpleRay;
    canvas
      ..save()
      ..translate(center.dx, center.dy)
      ..rotate(angle);
    for (var i = 0; i < 12; i++) {
      canvas
        ..drawPath(
            Path()
              ..moveTo(0, 0)
              ..lineTo(-r * 0.09, -r)
              ..lineTo(r * 0.09, -r)
              ..close(),
            paint)
        ..rotate(math.pi / 6);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_RaysPainter old) => old.angle != angle;
}

class _ConfettiPainter extends CustomPainter {
  const _ConfettiPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 390, size.height / 844);
    final ink = Paint()
      ..color = MwColors.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;
    void piece(double x, double y, double w, double h, double deg, Color c) {
      final rr = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(x, y), width: w, height: h), const Radius.circular(3));
      canvas
        ..save()
        ..translate(x, y)
        ..rotate(deg * math.pi / 180)
        ..translate(-x, -y)
        ..drawRRect(rr, Paint()..color = c)
        ..drawRRect(rr, ink)
        ..restore();
    }

    piece(47, 131, 14, 22, -20, MwColors.sun);
    piece(327, 101, 14, 22, 25, MwColors.lime);
    piece(66, 390, 12, 20, 35, MwColors.lime);
    piece(336, 360, 12, 20, -30, MwColors.sun);
    canvas
      ..drawCircle(const Offset(300, 210), 8, Paint()..color = MwColors.berry)
      ..drawCircle(const Offset(300, 210), 8, ink)
      ..drawCircle(const Offset(56, 240), 7, Paint()..color = MwColors.white)
      ..drawCircle(const Offset(56, 240), 7, ink);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
