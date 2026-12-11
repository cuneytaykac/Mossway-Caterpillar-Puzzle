import '../clues/clue_strategy.dart';
import '../model/generated_level.dart';
import '../uniqueness/uniqueness_enforcer.dart';

/// Adaylar arasından hangisinin seçileceği.
enum Pick {
  /// En kolay aday (öğretici, yeni kuralın ilk bölümleri, üçlünün ilki).
  easiest,

  /// Ortadaki aday (üçlünün ikincisi).
  middle,

  /// En zor aday (üçlünün üçüncüsü: kelebek bölümü).
  hardest,

  /// Grup içinde kolaydan zora yayılan seçim.
  spread,
}

/// Paketteki bir bölüm grubunun tarifi (ör. "84. bölüm: 7×7, kaygan, zor").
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
    this.minSlip = 0,
    this.minCurl = 0,
    this.tunnels = 0,
    this.candidatesPerLevel = 3,
    this.pick = Pick.spread,
    this.tier = LevelTier.easy,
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

  /// Kuralın gerçekten görünmesi için bölümde bulunması gereken en az işaret.
  final int minWalls;
  final int minSlip;
  final int minCurl;

  /// Bölüme kazılacak kütük tüneli sayısı (her biri iki uç).
  final int tunnels;

  /// Her bölüm için kaç aday üretilip zorluğa göre seçileceği.
  final int candidatesPerLevel;

  final Pick pick;

  /// Oyunda gösterilecek zorluk etiketi.
  final LevelTier tier;
}
