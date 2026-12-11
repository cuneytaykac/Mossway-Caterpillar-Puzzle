import '../../features/game/domain/reject_reason.dart';
import '../../features/level/domain/difficulty_tier.dart';
import '../../features/level/domain/level.dart';
import 'app_strings.dart';

/// Türkçe
final class TrStrings extends AppStrings {
  const TrStrings();

  @override
  String get languageName => 'Türkçe';

  @override
  String get homeTagline => 'Zihnini dinlendir. Her yaprağa bir kez.';
  @override
  String get play => 'Oyna';
  @override
  String get playAgain => 'Yeniden oyna';
  @override
  String level(int id) => 'Bölüm $id';
  @override
  String difficulty(DifficultyTier tier) => switch (tier) {
        DifficultyTier.easy => 'Kolay',
        DifficultyTier.medium => 'Orta',
        DifficultyTier.hard => 'Zor',
      };
  @override
  String get butterflyGarden => 'Kelebek bahçesi';
  @override
  String get removeAdsShort => 'Reklam\nyok';
  @override
  String get removeAds => 'Reklamları Kaldır';
  @override
  String ruleName(LevelRule rule) => switch (rule) {
        LevelRule.walls => 'çitler',
        LevelRule.tunnel => 'kütük tünelleri',
        LevelRule.slip => 'kaygan yapraklar',
        LevelRule.curl => 'kıvrık yapraklar',
        LevelRule.numbers => '',
      };
  @override
  String newRuleAt(int levelId, LevelRule rule) => 'Yeni kural $levelId. bölümde: ${ruleName(rule)}';
  @override
  String newRuleNow(LevelRule rule) => 'Yeni kural bu bölümde: ${ruleName(rule)}';
  @override
  String get heroImage => 'Büyük bir yaprağın üstünde gülümseyen tırtıl, önünde böğürtlen, yukarıda kelebek';
  @override
  String leavesEatenLabel(int count) => 'Yenen yaprak: $count';
  @override
  String get loadFailed => 'Bölümler yüklenemedi';
  @override
  String levelNotFound(int id) => 'Bölüm $id bulunamadı';
  @override
  String get home => 'Ana ekran';
  @override
  String get backToHome => 'Ana ekrana dön';
  @override
  String get settings => 'Ayarlar';

  @override
  String ruleDescription(Set<LevelRule> rules) => [
        'Böğürtlenleri sırayla ye, her yaprağa bir kez uğra.',
        if (rules.contains(LevelRule.walls)) 'Çit geçit vermez.',
        if (rules.contains(LevelRule.tunnel)) 'Kütüğe giren, aynı renkli öbür uçtan çıkar.',
        if (rules.contains(LevelRule.slip)) 'Kaygan yaprakta dönülmez.',
        if (rules.contains(LevelRule.curl)) 'Kıvrık yaprakta düz geçilmez.',
      ].join(' ');
  @override
  String get moveUndone => 'Hamle geri alındı, can kaybı yok.';
  @override
  String rejectMessage(RejectReason reason, {int? nextNumber}) => switch (reason) {
        RejectReason.outsideBoard => 'Tarlanın dışına çıkılmaz',
        RejectReason.notAdjacent => 'Tırtıl yalnızca yandaki yaprağa geçer',
        RejectReason.alreadyEaten => 'Bu yaprak yenmiş',
        RejectReason.blockedByFence => 'Çit geçit vermez!',
        RejectReason.wrongBerry =>
          nextNumber == null ? 'Böğürtlenler sırayla yenir' : 'Önce $nextNumber numaralı böğürtlen!',
        RejectReason.finishTooEarly => 'Son böğürtlen en sona kalır',
        RejectReason.mustGoStraight => 'Kaygan yaprakta dönülmez, düz geç!',
        RejectReason.mustTurn => 'Kıvrık yaprakta düz gidilmez, dön!',
      };
  @override
  String get hintNotice => 'İpucu: sıradaki 3 yaprak parlıyor';
  @override
  String leavesEaten(int eaten, int total) => 'Yenen yaprak $eaten/$total';
  @override
  String levelsToButterfly(int count) =>
      count == 1 ? 'Kelebeğe 1 bölüm' : 'Kelebeğe $count bölüm';
  @override
  String get undo => 'Geri al';
  @override
  String get restart => 'Baştan';
  @override
  String get hint => 'İpucu';
  @override
  String get undoHint => 'Son adımı geri al';
  @override
  String get restartHint => 'Bölümü baştan başlat';
  @override
  String get hintHint => 'Sıradaki üç yaprağı göster';

  @override
  String levelComplete(int id) => 'Bölüm $id tamam';
  @override
  String get fieldCleared => 'Tarla tamam';
  @override
  String get plusButterfly => '+1 kelebek';
  @override
  String garden(int count, int slots) => 'Bahçe $count/$slots';
  @override
  String get continueLabel => 'Devam';
  @override
  String get allLevelsDone => 'Bütün bölümler bitti';
  @override
  String get goToGarden => 'Bahçeye git';
  @override
  String get cocoonImage => 'Tarla tamamen yenmiş, köşedeki kozadan çıkan kelebek uçuyor';

  @override
  String get sound => 'Ses';
  @override
  String get vibration => 'Titreşim';
  @override
  String get language => 'Dil';
  @override
  String get phoneLanguage => 'Telefonun dili';
  @override
  String get restorePurchases => 'Satın alımları geri yükle';
  @override
  String get privacySettings => 'Gizlilik ayarları';
  @override
  String get privacyPolicy => 'Gizlilik politikası';
  @override
  String version(String v) => 'Sürüm $v';
  @override
  String get pricePlaceholder => '[FİYAT]';

  @override
  String get tutorialLabel => 'Öğretici';
  @override
  String get tutorialDrag => 'Parmağını sürükle, tırtıl yesin!';
  @override
  String get tutorialRulesTitle => 'İki kural var';
  @override
  String get tutorialRule1 => '1. Böğürtlenleri 1, 2, 3 sırasıyla ye.';
  @override
  String get tutorialRule2 => '2. Her yaprağa tam bir kez uğra; tarla bitince kozaya girersin.';
  @override
  String tutorialProgress(int count) => 'Öğretici · $count bölüm';
  @override
  String get newRuleLabel => 'Yeni kural';
  @override
  String ruleTitle(LevelRule rule) => switch (rule) {
        LevelRule.walls => 'Çitler',
        LevelRule.tunnel || LevelRule.numbers => 'Kütük tünelleri',
        LevelRule.slip => 'Kaygan yapraklar',
        LevelRule.curl => 'Kıvrık yapraklar',
      };
  @override
  String ruleExplain(LevelRule rule) => switch (rule) {
        LevelRule.walls => 'Çitin olduğu kenardan geçilmez; etrafından dolaş.',
        LevelRule.tunnel || LevelRule.numbers => 'İçi boş kütüğün bir ucundan giren tırtıl, aynı renkli öbür ucundan çıkar.',
        LevelRule.slip => 'Damlalı yaprakta dönülmez; düz geçip karşıdan çıkmalısın.',
        LevelRule.curl => 'Kıvrık oklu yaprakta düz gidilmez; mutlaka sağa ya da sola dönmelisin.',
      };
  @override
  String get gotIt => 'Anladım';

  @override
  String gardenNumber(int number) => '$number. bahçe';
  @override
  String butterfliesCount(int count, int slots) => '$count/$slots kelebek';
  @override
  String get gardenRule => 'Her 3 bölümde bir kelebek gelir.';
  @override
  String get keepPlaying => 'Oynamaya devam';
  @override
  String butterflyName(int index) => const ['Gök', 'Gül', 'Limon', 'Lavanta', 'Mercan', 'Nane', 'Gece', 'Yaprak', 'Kum', 'Erik', 'Pas', 'Kar'][index % 12];
  @override
  String butterflySemantic(String name) => '$name kelebeği';
  @override
  String lockedSlot(int levelId) => 'Bölüm $levelId ile gelir';

  @override
  String get purchasesInStoreVersion => 'Test sürümünde reklam yok; satın alma mağaza sürümünde gelecek';
  @override
  String get consentInStoreVersion => 'Reklam izinleri mağaza sürümünde gelecek';
  @override
  String get privacyPolicySoon => 'Gizlilik politikası sayfası hazırlanıyor';

  @override
  String get leavesUnit => 'yaprak';
  @override
  String get loading => 'Yapraklar hazırlanıyor…';
  @override
  String get subtitle => 'Tırtıl Bulmacası';
  @override
  String plusLeaves(int count) => '+$count yaprak';
  @override
  String newSpecies(String name) => 'Yeni tür: $name';
  @override
  String currentLanguage(String name) => 'Şu an: $name';
  @override
  String get close => 'Kapat';
  @override
  String get removeAdsTagline => 'Bölümler arasında kesinti olmadan, sadece sen ve tarla.';
  @override
  List<String> get adBenefits => ['Bölüm aralarında reklam yok', 'Tek seferlik ödeme, abonelik yok', 'Aynı mağaza hesabında geri yüklenir'];
  @override
  String buyFor(String price) => 'Satın al · $price';
  @override
  String get storeNote => 'Ödeme App Store ya da Google Play hesabından alınır.';
  @override
  String get wingspan => 'Kanat açıklığı';
  @override
  String get habitat => 'Nerede yaşar';
  @override
  String get funFact => 'İlginç bilgi';
  @override
  String get collection => 'Koleksiyon';
  @override
  String earnedAt(int levelId) => 'Bölüm $levelId\'de kazandın';
  @override
  String get newBadge => 'Yeni';
  @override
  String get nextSlot => 'Sıradaki';
  @override
  String get butterflyLevel => 'Bu bölümün sonunda kelebek var';
  @override
  String regionName(int index) => const ['Çayır', 'Böğürtlen Yolu', 'Çitli Bahçe', 'Kelebek Düzü', 'Kütük Korusu', 'Yosun Taşları', 'Gölgeli Patika', 'Arı Çayırı', 'Çiyli Yamaç', 'Fısıltı Ormanı', 'Kozalak Tepesi', 'Ay Işığı Bahçesi', 'Sarmaşık Yolu', 'Kuru Dere', 'Papatya Tarlası', 'Mantar Halkası', 'Rüzgârlı Sırt', 'Kehribar Koru', 'Son Çiçek', 'Kelebek Diyarı'][(index - 1) % 20];
  @override
  String regionTag(int index) => 'BÖLGE $index';
  @override
  String regionUnlocked(int index) => 'BÖLGE $index AÇILDI';
  @override
  String regionLockedHint(int levelId) => 'Bölüm $levelId bitince açılır';
  @override
  String get regionEnter => 'Başla';
  @override
  String get regionLocked => 'Kilitli bölge';
}
