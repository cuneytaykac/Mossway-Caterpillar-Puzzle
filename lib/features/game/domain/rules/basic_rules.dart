import '../reject_reason.dart';
import 'move_rule.dart';

/// Hedef hücre ızgaranın içinde olmalı.
final class InsideBoardRule implements MoveRule {
  const InsideBoardRule();

  @override
  RejectReason? check(MoveContext c) =>
      c.level.contains(c.target) ? null : RejectReason.outsideBoard;
}

/// Hedef, başın komşusu olmalı (çapraz yok).
final class AdjacencyRule implements MoveRule {
  const AdjacencyRule();

  @override
  RejectReason? check(MoveContext c) =>
      c.head.isAdjacentTo(c.target) ? null : RejectReason.notAdjacent;
}

/// Her yaprak bir kez yenir.
final class NotEatenRule implements MoveRule {
  const NotEatenRule();

  @override
  RejectReason? check(MoveContext c) =>
      c.path.contains(c.target) ? RejectReason.alreadyEaten : null;
}

/// Arada çit olan iki hücre arasında geçilmez.
final class FenceRule implements MoveRule {
  const FenceRule();

  @override
  RejectReason? check(MoveContext c) =>
      c.level.hasWallBetween(c.head, c.target) ? RejectReason.blockedByFence : null;
}

/// Tek yönlü yapraktan yalnızca okun gösterdiği yöne çıkılır.
final class OneWayRule implements MoveRule {
  const OneWayRule();

  @override
  RejectReason? check(MoveContext c) {
    final exit = c.level.exitDirectionOf(c.head);
    if (exit == null) return null;
    return c.head.step(exit) == c.target ? null : RejectReason.wrongDirection;
  }
}

/// Böğürtlenler sırayla yenir.
final class BerryOrderRule implements MoveRule {
  const BerryOrderRule();

  @override
  RejectReason? check(MoveContext c) {
    final number = c.level.numberAt(c.target);
    if (number == null) return null;
    return number == c.nextNumber ? null : RejectReason.wrongBerry;
  }
}

/// Son böğürtlen, bütün yapraklar yendikten sonra yenir; yol orada biter.
final class FinishLastRule implements MoveRule {
  const FinishLastRule();

  @override
  RejectReason? check(MoveContext c) {
    if (c.target != c.level.end) return null;
    final isLastStep = c.path.length == c.level.cellCount - 1;
    return isLastStep ? null : RejectReason.finishTooEarly;
  }
}
