import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/mw_colors.dart';
import '../../../core/theme/mw_text.dart';
import '../../../core/widgets/mw/forest_background.dart';
import '../../../core/widgets/mw/mw_button.dart';
import '../../game/presentation/widgets/rule_badge.dart';
import '../domain/region.dart';
import '../region_providers.dart';
import 'widgets/region_barrier.dart';

/// Bölge açılış ekranı: bariyer iki yana açılır, karanlık dağılır, aralıktan
/// ışık girer ve bölgenin kartı yerine oturur. Bariyer o bölgenin kuralından
/// yapıldığı için oyuncu kuralın malzemesini açılma anında görür.
class RegionUnlockScreen extends ConsumerWidget {
  const RegionUnlockScreen({super.key, required this.regionIndex});

  final int regionIndex;

  static const _duration = Duration(milliseconds: 2100);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final region = ref.watch(regionProvider(regionIndex));
    return Scaffold(
      backgroundColor: MwColors.forest,
      body: ForestBackground(
        child: SafeArea(
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: _duration,
            builder: (context, t, _) => _Stage(region: region, t: t),
          ),
        ),
      ),
    );
  }
}

class _Stage extends StatelessWidget {
  const _Stage({required this.region, required this.t});

  final Region region;

  /// 0..1 arası ham zaman; aşamalar buradan türetilir.
  final double t;

  static double _phase(double t, double start, double span) =>
      ((t - start) / span).clamp(0.0, 1.0);

  @override
  Widget build(BuildContext context) {
    final open = Curves.easeInOutCubic.transform(_phase(t, 0.06, 0.46));
    final card = Curves.easeOutBack.transform(_phase(t, 0.44, 0.5));
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final barrierHeight = BarrierPainter.heightFor(region.barrier, width);
        return Stack(
          alignment: Alignment.topCenter,
          children: [
            // Aralıktan dökülen ışık: bariyer açıldıkça güçlenir.
            Positioned(
              left: 0,
              right: 0,
              top: constraints.maxHeight * 0.18,
              height: constraints.maxHeight * 0.5,
              child: IgnorePointer(
                child: Opacity(
                  opacity: 0.75 * open,
                  child: const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xCCFFE9A3), Color(0x00FFE9A3)],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              top: constraints.maxHeight * 0.16,
              child: RegionBarrier(
                kind: region.barrier,
                width: width,
                open: open,
              ),
            ),
            Positioned(
              left: 20,
              right: 20,
              top: constraints.maxHeight * 0.16 + barrierHeight + 26,
              child: Opacity(
                opacity: card.clamp(0.0, 1.0),
                child: Transform.translate(
                  offset: Offset(0, 60 * (1 - card)),
                  child: _RegionCard(region: region),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Açılan bölgenin kartı: adı, varsa yeni kuralı ve giriş butonu.
class _RegionCard extends StatelessWidget {
  const _RegionCard({required this.region});

  final Region region;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final rule = region.newRule;
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 20, 18, 18),
      decoration: BoxDecoration(
        color: MwColors.cream,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: MwColors.ink, width: 3),
        boxShadow: const [BoxShadow(color: MwColors.ink, offset: Offset(0, 8))],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: MwColors.lime,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: MwColors.ink, width: 2.5),
            ),
            child: Text(
              strings.regionUnlocked(region.index),
              style: MwText.body(12, weight: FontWeight.w800, color: MwColors.ink, height: 1),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            strings.regionName(region.index),
            textAlign: TextAlign.center,
            style: MwText.display(34, color: MwColors.ink),
          ),
          if (rule != null) ...[
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                RuleBadge(rule: rule, size: 34),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    strings.ruleTitle(rule),
                    style: MwText.body(17, weight: FontWeight.w800, color: MwColors.ink),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              strings.ruleExplain(rule),
              textAlign: TextAlign.center,
              style: MwText.body(15, weight: FontWeight.w600, color: MwColors.creamMuted, height: 1.35),
            ),
          ],
          const SizedBox(height: 16),
          MwButton(
            label: strings.regionEnter,
            height: 62,
            fontSize: 25,
            onPressed: () => context.go(AppRoutes.level(region.firstLevel)),
          ),
        ],
      ),
    );
  }
}
