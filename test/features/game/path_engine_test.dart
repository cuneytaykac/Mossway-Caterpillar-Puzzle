import 'package:flutter_test/flutter_test.dart';
import 'package:tirtil/features/game/domain/hint_finder.dart';
import 'package:tirtil/features/game/domain/move_result.dart';
import 'package:tirtil/features/game/domain/move_validator.dart';
import 'package:tirtil/features/game/domain/path_engine.dart';
import 'package:tirtil/features/game/domain/reject_reason.dart';
import 'package:tirtil/features/level/domain/cell.dart';
import 'package:tirtil/features/level/domain/direction.dart';
import 'package:tirtil/features/level/domain/level.dart';
import 'package:tirtil/features/level/domain/wall.dart';

void main() {
  const engine = PathEngine(MoveValidator.standard());

  // 3×3 yılan çözüm: (0,0)→(0,2), (1,2)→(1,0), (2,0)→(2,2)
  const solution = [
    Cell(0, 0), Cell(0, 1), Cell(0, 2), Cell(1, 2), Cell(1, 1),
    Cell(1, 0), Cell(2, 0), Cell(2, 1), Cell(2, 2),
  ];
  Level level({Set<Wall> walls = const {}, Map<Cell, Direction> oneWay = const {}}) => Level(
        id: 1,
        size: 3,
        numbers: const [Cell(0, 0), Cell(1, 1), Cell(2, 2)],
        solution: solution,
        walls: walls,
        oneWay: oneWay,
      );

  List<Cell> play(Level l, List<Cell> cells) {
    var path = engine.initialPath(l);
    for (final c in cells) {
      final r = engine.enter(l, path, c);
      if (r is MoveAccepted) path = r.path;
    }
    return path;
  }

  RejectReason? reasonFor(Level l, List<Cell> path, Cell target) =>
      switch (engine.enter(l, path, target)) {
        MoveRejected(:final reason) => reason,
        _ => null,
      };

  test('çözüm yolu baştan sona oynanınca bölüm biter', () {
    var path = engine.initialPath(level());
    MoveResult? last;
    for (final c in solution.skip(1)) {
      last = engine.enter(level(), path, c);
      path = (last as MoveAccepted).path;
    }
    expect((last as MoveAccepted).isComplete, isTrue);
  });

  test('komşu olmayan hücre reddedilir', () {
    expect(reasonFor(level(), const [Cell(0, 0)], const Cell(1, 1)), RejectReason.notAdjacent);
  });

  test('böğürtlenler sırayla yenir', () {
    final path = play(level(), const [Cell(1, 0), Cell(2, 0), Cell(2, 1)]);
    expect(reasonFor(level(), path, const Cell(2, 2)), RejectReason.wrongBerry);
  });

  test('çitten geçilmez', () {
    final l = level(walls: {Wall(const Cell(0, 0), const Cell(0, 1))});
    expect(reasonFor(l, const [Cell(0, 0)], const Cell(0, 1)), RejectReason.blockedByFence);
  });

  test('tek yönlü yapraktan yalnızca ok yönüne çıkılır', () {
    final l = level(oneWay: {const Cell(0, 1): Direction.right});
    final path = play(l, const [Cell(0, 1)]);
    expect(reasonFor(l, path, const Cell(1, 1)), RejectReason.wrongDirection);
    expect(engine.enter(l, path, const Cell(0, 2)), isA<MoveAccepted>());
  });

  test('gövdedeki eski hücreye dokunmak yolu kısaltır, geri al son adımı siler', () {
    final path = play(level(), const [Cell(0, 1), Cell(0, 2), Cell(1, 2)]);
    final cut = engine.enter(level(), path, const Cell(0, 1));
    expect((cut as MoveTruncated).path, const [Cell(0, 0), Cell(0, 1)]);
    expect(engine.undo(path), const [Cell(0, 0), Cell(0, 1), Cell(0, 2)]);
    expect(engine.undo(const [Cell(0, 0)]), const [Cell(0, 0)]);
  });

  test('ipucu, sapılan yeri ve sıradaki 3 hücreyi verir', () {
    final hint = const HintFinder().find(level(), const [Cell(0, 0), Cell(1, 0)]);
    expect(hint.keepLength, 1);
    expect(hint.cells, const [Cell(0, 1), Cell(0, 2), Cell(1, 2)]);
  });
}
