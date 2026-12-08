/// Bir hamlenin neden kabul edilmediği. Metne çevirmek sunum katmanının işidir.
enum RejectReason {
  outsideBoard,
  notAdjacent,
  alreadyEaten,
  blockedByFence,
  wrongDirection,
  wrongBerry,
  finishTooEarly,
}
