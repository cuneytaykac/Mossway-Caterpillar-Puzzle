import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/animation/pulse_provider.dart';
import '../../../../core/theme/mw_colors.dart';
import '../../../level/domain/cell.dart';
import '../state/game_state.dart';
import 'board_geometry.dart';
import 'board_painter.dart';
import 'game_layer_painter.dart';

/// Oyun alanı: iki çizim katmanı ve parmak hareketleri. Durum tutmaz; olayları
/// dışarıya (ViewModel'e) iletir.
class BoardView extends ConsumerWidget {
  const BoardView({
    super.key,
    required this.state,
    required this.onCellTouched,
    required this.onDragEnd,
  });

  final GameState state;
  final ValueChanged<Cell> onCellTouched;
  final VoidCallback onDragEnd;

  static const _pulsePeriod = Duration(milliseconds: 1400);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Her periyotta yeniden başlayan 0→1 sayacı: sıradaki böğürtlenin halkası
    // ve ipucu parıltısı bununla döner.
    final tick = ref.watch(pulseProvider(_pulsePeriod)).value ?? 0;
    return AspectRatio(
      aspectRatio: 1,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final geometry = BoardGeometry(gridSize: state.level.size, side: constraints.maxWidth);
          void touch(Offset position) {
            final cell = geometry.cellAt(position);
            if (cell != null) onCellTouched(cell);
          }

          return DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(constraints.maxWidth * 28 / 358),
              boxShadow: const [BoxShadow(color: MwColors.ink, offset: Offset(0, 8))],
            ),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              dragStartBehavior: DragStartBehavior.down,
              onTapDown: (d) => touch(d.localPosition),
              onTapUp: (_) => onDragEnd(),
              onPanStart: (d) => touch(d.localPosition),
              onPanUpdate: (d) => touch(d.localPosition),
              onPanEnd: (_) => onDragEnd(),
              onPanCancel: onDragEnd,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  RepaintBoundary(child: CustomPaint(painter: BoardPainter(level: state.level))),
                  RepaintBoundary(
                    child: TweenAnimationBuilder<double>(
                      // Her hamlede yeniden başlar: yenen böğürtlen küçülür.
                      key: ValueKey(state.path.length),
                      tween: Tween(begin: 0, end: 1),
                      duration: const Duration(milliseconds: 240),
                      builder: (context, t, _) => TweenAnimationBuilder<double>(
                        key: ValueKey(tick),
                        tween: Tween(begin: 0, end: 1),
                        duration: _pulsePeriod,
                        builder: (context, pulse, _) => CustomPaint(
                          painter: GameLayerPainter(
                            level: state.level,
                            path: state.path,
                            hint: state.hint,
                            rejectMarker: state.rejectMarker,
                            eatProgress: t,
                            pulse: pulse,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
