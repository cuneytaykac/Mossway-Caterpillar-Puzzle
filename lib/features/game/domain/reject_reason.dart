/// Bir hamlenin neden kabul edilmediği. Metne çevirmek sunum katmanının işidir.
enum RejectReason {
  outsideBoard,
  notAdjacent,
  alreadyEaten,
  blockedByFence,
  wrongBerry,
  finishTooEarly,

  /// Kaygan yaprakta dönülmeye çalışıldı.
  mustGoStraight,

  /// Kıvrık yaprakta düz geçilmeye çalışıldı.
  mustTurn,
}
