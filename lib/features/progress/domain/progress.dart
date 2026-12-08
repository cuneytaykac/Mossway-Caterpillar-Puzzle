/// Oyuncunun ilerlemesi. Her 3 bölümde bir kelebek kazanılır.
final class Progress {
  const Progress({this.highestCompleted = 0});

  static const int levelsPerButterfly = 3;

  /// Bitirilen en yüksek bölüm numarası (0: hiç).
  final int highestCompleted;

  /// Oyna butonunun açacağı bölüm.
  int get currentLevel => highestCompleted + 1;

  int get butterflies => highestCompleted ~/ levelsPerButterfly;

  /// Bu bölüm bitince yeni bir kelebek kazanılıyor mu?
  static bool earnsButterfly(int levelId) => levelId % levelsPerButterfly == 0;

  Progress completing(int levelId) => levelId > highestCompleted
      ? Progress(highestCompleted: levelId)
      : this;
}
