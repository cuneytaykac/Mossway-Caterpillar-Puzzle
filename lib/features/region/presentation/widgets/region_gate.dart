import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/theme/mw_colors.dart';
import '../../../../core/theme/mw_text.dart';
import '../../../level/domain/level.dart';
import '../../domain/barrier_kind.dart';
import 'barrier_sign.dart';
import 'region_barrier.dart';

/// Kilitli tarafın karartması. Yolun ve arka planın üstünde, ama kilitli
/// düğümlerin **altında** durur: karanlık geriye çöker, düğümler siluet
/// olarak okunur. Verildiği alanı kaplar; altı bariyerin ortasına denk gelir.
class RegionVeil extends StatelessWidget {
  const RegionVeil({super.key});

  /// Karartmanın bariyere yaklaşırken söndüğü mesafe.
  static const fade = 96.0;

  /// Karartma haritanın tepesinden başlar: arka plandaki büyük yapraklar da
  /// dahil, kilitli tarafta ne varsa kararır. Sayaçların kendi koyu zemini
  /// olduğu için üstte boşluk bırakmaya gerek yok.
  static const topGap = 0.0;

  /// Karartmanın yoğunluğu: kilitli düğümler siluet gibi seçilsin.
  static const _alpha = 0.9;

  @override
  Widget build(BuildContext context) => IgnorePointer(
        child: Column(
          // Boyalı kutuların çocuğu yok: esnetilmezse genişlikleri sıfır kalır.
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(child: ColoredBox(color: MwColors.regionVeil.withValues(alpha: _alpha))),
            SizedBox(
              height: fade,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      MwColors.regionVeil.withValues(alpha: _alpha),
                      MwColors.regionVeil.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      );
}

/// Haritada kilitli bölgenin kapısı: yolu kapatan bariyer ve üstündeki
/// tabela. Karartma ayrı bir katman ([RegionVeil]); bu ikisi en üstte durur.
class RegionGate extends StatelessWidget {
  const RegionGate({
    super.key,
    required this.regionIndex,
    required this.barrier,
    required this.unlockedBy,
    required this.width,
    this.newRule,
  });

  final int regionIndex;
  final BarrierKind barrier;

  /// Bölgeyi açacak bölüm.
  final int unlockedBy;

  /// Bariyerin çizileceği genişlik.
  final double width;

  final LevelRule? newRule;

  @override
  Widget build(BuildContext context) {
    final barrierHeight = BarrierPainter.heightFor(barrier, width);
    return Semantics(
      label: context.strings.regionLocked,
      child: Stack(
        fit: StackFit.expand,
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 0,
            bottom: 0,
            child: RegionBarrier(kind: barrier, width: width),
          ),
          // Tabela sola yaslı: sağ taraf kilitli düğümlere kalsın.
          Positioned(
            left: 20,
            width: width * 0.62,
            bottom: barrierHeight * 0.78,
            child: BarrierSign(
              regionIndex: regionIndex,
              unlockedBy: unlockedBy,
              newRule: newRule,
            ),
          ),
        ],
      ),
    );
  }
}

/// Haritada kilitli bölge düğümü: koyu, numarası seçilir ama soluk.
class LockedNode extends StatelessWidget {
  const LockedNode({super.key, required this.level, this.diameter = 46});

  final int level;
  final double diameter;

  @override
  Widget build(BuildContext context) => Container(
        width: diameter,
        height: diameter,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: MwColors.lockedNode,
          shape: BoxShape.circle,
          border: Border.all(color: MwColors.lockedNodeLine, width: 3),
        ),
        child: Text(
          '$level',
          style: MwText.body(
            diameter >= 46 ? 18 : 15,
            weight: FontWeight.w800,
            color: MwColors.lockedNodeText,
            height: 1,
          ),
        ),
      );
}
