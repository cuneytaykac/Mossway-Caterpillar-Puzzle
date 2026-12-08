import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

import '../../../level/domain/cell.dart';
import '../state/game_state.dart';
import 'board_geometry.dart';
import 'board_painter.dart';
import 'game_layer_painter.dart';

/// Oyun alanı: iki çizim katmanı ve parmak hareketleri. Durum tutmaz; olayları
/// dışarıya (ViewModel'e) iletir.
class BoardView extends StatelessWidget {
  const BoardView({
    super.key,
    required this.state,
    required this.onCellTouched,
    required this.onDragEnd,
  });

  final GameState state;
  final ValueChanged<Cell> onCellTouched;
  final VoidCallback onDragEnd;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final geometry = BoardGeometry(
            gridSize: state.level.size,
            side: constraints.maxWidth,
          );
          void touch(Offset position) {
            final cell = geometry.cellAt(position);
            if (cell != null) onCellTouched(cell);
          }

          return DecoratedBox(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(16)),
              boxShadow: [BoxShadow(color: Color(0x59140A00), offset: Offset(0, 10), blurRadius: 14)],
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
                RepaintBoundary(
                  child: CustomPaint(painter: BoardPainter(level: state.level)),
                ),
                RepaintBoundary(
                  // Her hamlede yeniden başlayan kısa animasyon: yenen böğürtlen küçülür.
                  child: TweenAnimationBuilder<double>(
                    key: ValueKey(state.path.length),
                    tween: Tween(begin: 0, end: 1),
                    duration: const Duration(milliseconds: 240),
                    builder: (context, t, _) => CustomPaint(
                      painter: GameLayerPainter(
                        level: state.level,
                        path: state.path,
                        hint: state.hint,
                        rejectMarker: state.rejectMarker,
                        eatProgress: t,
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
