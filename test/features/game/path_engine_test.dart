import 'package:flutter_test/flutter_test.dart';
import 'package:mossway/features/game/domain/hint_finder.dart';
import 'package:mossway/features/game/domain/move_result.dart';
import 'package:mossway/features/game/domain/move_validator.dart';
import 'package:mossway/features/game/domain/path_engine.dart';
import 'package:mossway/features/game/domain/reject_reason.dart';
import 'package:mossway/features/level/domain/cell.dart';
import 'package:mossway/features/level/domain/level.dart';
import 'package:mossway/features/level/domain/wall.dart';

void main() {
  const engine = PathEngine(MoveValidator.standard());

  // 3×3 yılan çözüm: (0,0)→(0,2), (1,2)→(1,0), (2,0)→(2,2)
  const solution = [
    Cell(0, 0), Cell(0, 1), Cell(0, 2), Cell(1, 2), Cell(1, 1),
    Cell(1, 0), Cell(2, 0), Cell(2, 1), Cell(2, 2),
  ];
  Level level({
    Set<Wall> walls = const {},
    List<Tunnel> tunnels = const [],
    Set<Cell> slip = const {},
    Set<Cell> curl = const {},
  }) =>
      Level(
        id: 1,
        size: 3,
        numbers: const [Cell(0, 0), Cell(1, 1), Cell(2, 2)],
        solution: solution,
        walls: walls,
        tunnels: tunnels,
        slip: slip,
        curl: curl,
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

  test('tünele girilince öbür uçtan çıkılır; geri al ikisini birden siler', () {
    final l = level(tunnels: const [(a: Cell(0, 1), b: Cell(2, 0))]);
    final result = engine.enter(l, const [Cell(0, 0)], const Cell(0, 1));
    expect(result, isA<MoveAccepted>());
    final accepted = result as MoveAccepted;
    expect(accepted.throughTunnel, isTrue);
    expect(accepted.path, const [Cell(0, 0), Cell(0, 1), Cell(2, 0)]);
    expect(engine.undo(l, accepted.path), const [Cell(0, 0)]);
    // Tünel ağzına dokunmak tırtılı kütükte bırakmaz: öbür uç da kalır.
    final longer = [...accepted.path, const Cell(2, 1)];
    expect((engine.enter(l, longer, const Cell(0, 1)) as MoveTruncated).path,
        const [Cell(0, 0), Cell(0, 1), Cell(2, 0)]);
  });

  test('kaygan yaprakta dönülmez, düz geçilir', () {
    final l = level(slip: {const Cell(0, 1)});
    final path = play(l, const [Cell(0, 1)]);
    expect(reasonFor(l, path, const Cell(1, 1)), RejectReason.mustGoStraight);
    expect(engine.enter(l, path, const Cell(0, 2)), isA<MoveAccepted>());
  });

  test('kıvrık yaprakta düz geçilmez, dönülür', () {
    final l = level(curl: {const Cell(0, 1)});
    final path = play(l, const [Cell(0, 1)]);
    expect(reasonFor(l, path, const Cell(0, 2)), RejectReason.mustTurn);
    expect(engine.enter(l, path, const Cell(1, 1)), isA<MoveAccepted>());
  });

  test('gövdedeki eski hücreye dokunmak yolu kısaltır, geri al son adımı siler', () {
    final path = play(level(), const [Cell(0, 1), Cell(0, 2), Cell(1, 2)]);
    final cut = engine.enter(level(), path, const Cell(0, 1));
    expect((cut as MoveTruncated).path, const [Cell(0, 0), Cell(0, 1)]);
    expect(engine.undo(level(), path), const [Cell(0, 0), Cell(0, 1), Cell(0, 2)]);
    expect(engine.undo(level(), const [Cell(0, 0)]), const [Cell(0, 0)]);
  });

  test('ipucu, sapılan yeri ve sıradaki 3 hücreyi verir', () {
    final hint = const HintFinder().find(level(), const [Cell(0, 0), Cell(1, 0)]);
    expect(hint.keepLength, 1);
    expect(hint.cells, const [Cell(0, 1), Cell(0, 2), Cell(1, 2)]);
  });
}
