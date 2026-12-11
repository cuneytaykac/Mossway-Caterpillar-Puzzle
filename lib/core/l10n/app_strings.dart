import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../../features/game/domain/reject_reason.dart';
import '../../features/level/domain/difficulty_tier.dart';
import '../../features/level/domain/level.dart';
import 'strings_de.dart';
import 'strings_en.dart';
import 'strings_es.dart';
import 'strings_fr.dart';
import 'strings_it.dart';
import 'strings_pt.dart';
import 'strings_tr.dart';

/// Oyunun bütün metinleri. Her dil bu sınıfı uygulayan ayrı bir dosyadır;
/// yeni dil = yeni dosya + [_byCode] içine bir satır (açık/kapalı ilkesi).
abstract class AppStrings {
  const AppStrings();

  /// Dilin kendi adıyla gösterimi, ör. "Deutsch".
  String get languageName;

  static const delegate = _AppStringsDelegate();

  static const Map<String, AppStrings> _byCode = {
    'tr': TrStrings(),
    'en': EnStrings(),
    'de': DeStrings(),
    'fr': FrStrings(),
    'es': EsStrings(),
    'pt': PtStrings(),
    'it': ItStrings(),
  };

  /// Desteklenen diller, Ayarlar'daki sırayla.
  static List<String> get languageCodes => _byCode.keys.toList();

  static List<Locale> get supportedLocales => [for (final c in languageCodes) Locale(c)];

  /// Desteklenmeyen dilde İngilizceye düşer.
  static AppStrings forLanguage(String code) => _byCode[code] ?? const EnStrings();

  static AppStrings of(BuildContext context) =>
      Localizations.of<AppStrings>(context, AppStrings) ?? const TrStrings();

  // Ana ekran
  String get homeTagline;
  String get play;
  String get playAgain;
  String level(int id);
  String levelWithDifficulty(int id, DifficultyTier tier) => '${level(id)} · ${difficulty(tier)}';
  String difficulty(DifficultyTier tier);
  String get butterflyGarden;
  String get removeAdsShort;
  String get removeAds;
  String ruleName(LevelRule rule);
  String newRuleAt(int levelId, LevelRule rule);
  String newRuleNow(LevelRule rule);
  String get heroImage;
  String leavesEatenLabel(int count);
  String get loadFailed;
  String levelNotFound(int id);
  String get home;
  String get backToHome;
  String get settings;

  // Oyun ekranı
  String ruleDescription(Set<LevelRule> rules);
  String get moveUndone;
  String rejectMessage(RejectReason reason, {int? nextNumber});
  String get hintNotice;
  String leavesEaten(int eaten, int total);
  String levelsToButterfly(int count);
  String get undo;
  String get restart;
  String get hint;
  String get undoHint;
  String get restartHint;
  String get hintHint;

  // Bölüm tamam
  String levelComplete(int id);
  String get fieldCleared;
  String get plusButterfly;
  String garden(int count, int slots);
  String get continueLabel;
  String get allLevelsDone;
  String get goToGarden;
  String get cocoonImage;

  // Ayarlar
  String get sound;
  String get vibration;
  String get language;
  String get phoneLanguage;
  String get restorePurchases;
  String get privacySettings;
  String get privacyPolicy;
  String version(String v);
  String get pricePlaceholder;

  // Öğretici ve yeni kural kartı
  String get tutorialLabel;
  String get tutorialDrag;
  String get tutorialRulesTitle;
  String get tutorialRule1;
  String get tutorialRule2;
  String tutorialProgress(int count);
  String get newRuleLabel;
  String ruleTitle(LevelRule rule);
  String ruleExplain(LevelRule rule);
  String get gotIt;

  // Kelebek bahçesi
  String gardenNumber(int number);
  String butterfliesCount(int count, int slots);
  String get gardenRule;
  String get keepPlaying;
  String butterflyName(int index);
  String butterflySemantic(String name);
  String lockedSlot(int levelId);

  // Henüz test sürümünde olmayanlar
  String get purchasesInStoreVersion;
  String get consentInStoreVersion;
  String get privacyPolicySoon;

  // Canlı tasarım
  String get leavesUnit;
  String get loading;
  String get subtitle;
  String plusLeaves(int count);
  String newSpecies(String name);
  String currentLanguage(String name);
  String get close;
  String get removeAdsTagline;
  List<String> get adBenefits;
  String buyFor(String price);
  String get storeNote;
  String get wingspan;
  String get habitat;
  String get funFact;
  String get collection;
  String earnedAt(int levelId);
  String get newBadge;
  String get nextSlot;
  String get butterflyLevel;

  /// Bölgenin adı; [index] 1'den başlar.
  String regionName(int index);

  /// "BÖLGE 3" gibi kısa bölge etiketi.
  String regionTag(int index);

  /// "BÖLGE 3 AÇILDI" — bölge açılış kartının başlığı.
  String regionUnlocked(int index);

  /// Kilitli bölgenin tabelası: hangi bölüm bitince açılacağı.
  String regionLockedHint(int levelId);

  /// Bölge açılış kartındaki giriş butonu.
  String get regionEnter;

  /// Kilitli bölge düğümlerinin erişilebilirlik etiketi.
  String get regionLocked;
}

extension AppStringsContext on BuildContext {
  AppStrings get strings => AppStrings.of(this);
}

class _AppStringsDelegate extends LocalizationsDelegate<AppStrings> {
  const _AppStringsDelegate();

  @override
  bool isSupported(Locale locale) => AppStrings.languageCodes.contains(locale.languageCode);

  @override
  Future<AppStrings> load(Locale locale) =>
      SynchronousFuture(AppStrings.forLanguage(locale.languageCode));

  @override
  bool shouldReload(_AppStringsDelegate old) => false;
}
