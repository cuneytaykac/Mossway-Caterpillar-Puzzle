import 'dart:math' as math;

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/mw_colors.dart';
import '../../../core/theme/mw_text.dart';
import '../../../core/widgets/mw/forest_background.dart';
import '../../../core/widgets/mw/mw_button.dart';
import '../../../core/widgets/mw/mw_icon_button.dart';
import '../../../core/widgets/mw/mw_panel.dart';

/// Reklamları kaldırma ekranı. Satın alma mağaza sürümünde bağlanacak; şimdilik
/// buton bunu söyleyen bir not gösterir.
class RemoveAdsScreen extends StatelessWidget {
  const RemoveAdsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    void later() => ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(strings.purchasesInStoreVersion)));
    return Scaffold(
      backgroundColor: MwColors.forest,
      body: ForestBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: MwBackButton(tooltip: strings.settings, onPressed: () => context.go(AppRoutes.settings)),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const SizedBox(height: 8),
                        const _NoAdsArt(),
                        const SizedBox(height: 6),
                        Text(strings.removeAds, textAlign: TextAlign.center, style: MwText.display(36)),
                        const SizedBox(height: 10),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 300),
                          child: Text(strings.removeAdsTagline,
                              textAlign: TextAlign.center,
                              style: MwText.body(15, weight: FontWeight.w600, color: MwColors.softText, height: 1.45)),
                        ),
                        const SizedBox(height: 20),
                        MwPanel(
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            children: [
                              for (final b in strings.adBenefits)
                                Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 7),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 30,
                                        height: 30,
                                        decoration: BoxDecoration(
                                          color: MwColors.leafGreen,
                                          shape: BoxShape.circle,
                                          border: Border.all(color: MwColors.ink, width: 2.5),
                                        ),
                                        child: const Icon(Icons.check_rounded, size: 18, color: MwColors.ink),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(child: Text(b, style: MwText.body(16, weight: FontWeight.w700))),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                MwButton(label: strings.buyFor(strings.pricePlaceholder), fontSize: 26, height: 70, onPressed: later),
                TextButton(
                  onPressed: later,
                  child: Text(strings.restorePurchases, style: MwText.body(15, weight: FontWeight.w800)),
                ),
                Text(strings.storeNote, textAlign: TextAlign.center, style: MwText.body(12, weight: FontWeight.w600, color: MwColors.mossText)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Üzeri yaprak sapıyla çizilmiş "REKLAM" etiketi.
class _NoAdsArt extends StatelessWidget {
  const _NoAdsArt();

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
        child: SizedBox(
          width: 240,
          height: 200,
          child: Stack(
            children: [
              Positioned(
                left: 30,
                top: 10,
                child: Container(
                  width: 180,
                  height: 180,
                  decoration: const BoxDecoration(color: MwColors.decorLeafLight, shape: BoxShape.circle),
                ),
              ),
              Positioned(
                left: 40,
                top: 66,
                child: Transform.rotate(
                  angle: -8 * math.pi / 180,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                    decoration: BoxDecoration(
                      color: MwColors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: MwColors.ink, width: 3),
                      boxShadow: const [BoxShadow(color: MwColors.ink, offset: Offset(0, 5))],
                    ),
                    child: Text('AD', style: MwText.display(40, color: const Color(0xFFB8B8B8)).copyWith(letterSpacing: 4)),
                  ),
                ),
              ),
              const Positioned.fill(child: CustomPaint(painter: _StrikePainter())),
            ],
          ),
        ),
      );
}

class _StrikePainter extends CustomPainter {
  const _StrikePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(36, 150)
      ..cubicTo(80, 120, 150, 80, 206, 46);
    Paint line(Color c, double w) => Paint()
      ..color = c
      ..style = PaintingStyle.stroke
      ..strokeWidth = w
      ..strokeCap = StrokeCap.round;
    canvas
      ..drawPath(path, line(MwColors.ink, 18))
      ..drawPath(path, line(MwColors.leafGreen, 11));
    final leaf = Path()
      ..moveTo(200, 40)
      ..cubicTo(214, 30, 226, 34, 228, 44)
      ..cubicTo(222, 54, 210, 54, 200, 40)
      ..close();
    canvas
      ..drawPath(leaf, Paint()..color = MwColors.leafGreen)
      ..drawPath(leaf, line(MwColors.ink, 3));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
