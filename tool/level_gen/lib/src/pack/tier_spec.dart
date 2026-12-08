import '../clues/clue_strategy.dart';
import '../uniqueness/uniqueness_enforcer.dart';

/// Paketteki bir bölüm grubunun tarifi (ör. "21–30: 6×6, çitli").
final class TierSpec {
  const TierSpec({
    required this.name,
    required this.count,
    required this.size,
    required this.minInteriorNumbers,
    required this.maxInteriorNumbers,
    required this.clueWeights,
    required this.limits,
    this.minWalls = 0,
    this.minOneWay = 0,
    this.candidatesPerLevel = 3,
    this.pickEasiest = false,
  });

  final String name;

  /// Bu gruptan pakete girecek bölüm sayısı.
  final int count;

  /// Izgara kenar uzunluğu.
  final int size;

  /// Başta konacak ara sayı aralığı (1 ve son sayı hariç).
  final int minInteriorNumbers;
  final int maxInteriorNumbers;

  /// Tek çözüm için hangi ipucunun ne sıklıkla seçileceği.
  final Map<ClueKind, int> clueWeights;

  final ClueLimits limits;

  /// Kuralın gerçekten öğretilmesi için bölümde bulunması gereken en az çit / tek yönlü hücre.
  final int minWalls;
  final int minOneWay;

  /// Her bölüm için kaç aday üretilip zorluğa göre seçileceği.
  final int candidatesPerLevel;

  /// `true`: en kolay adaylar seçilir (öğretici). `false`: kolaydan zora yayılır.
  final bool pickEasiest;
}
