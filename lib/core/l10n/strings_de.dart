import '../../features/game/domain/reject_reason.dart';
import '../../features/level/domain/difficulty_tier.dart';
import '../../features/level/domain/level.dart';
import 'app_strings.dart';

/// Deutsch
final class DeStrings extends AppStrings {
  const DeStrings();

  @override
  String get languageName => 'Deutsch';

  @override
  String get homeTagline => 'Gönn deinem Kopf eine Pause. Jedes Blatt nur einmal.';
  @override
  String get play => 'Spielen';
  @override
  String get playAgain => 'Nochmal spielen';
  @override
  String level(int id) => 'Level $id';
  @override
  String difficulty(DifficultyTier tier) => switch (tier) {
        DifficultyTier.easy => 'Leicht',
        DifficultyTier.medium => 'Mittel',
        DifficultyTier.hard => 'Schwer',
      };
  @override
  String get butterflyGarden => 'Schmetterlingsgarten';
  @override
  String get removeAdsShort => 'Keine\nWerbung';
  @override
  String get removeAds => 'Werbung entfernen';
  @override
  String ruleName(LevelRule rule) => switch (rule) {
        LevelRule.walls => 'Zäune',
        LevelRule.tunnel => 'Baumstamm-Tunnel',
        LevelRule.slip => 'rutschige Blätter',
        LevelRule.curl => 'Kringelblätter',
        LevelRule.numbers => '',
      };
  @override
  String newRuleAt(int levelId, LevelRule rule) => 'Neue Regel ab Level $levelId: ${ruleName(rule)}';
  @override
  String newRuleNow(LevelRule rule) => 'Neue Regel in diesem Level: ${ruleName(rule)}';
  @override
  String get heroImage => 'Eine lächelnde Raupe auf einem großen Blatt, davor eine Beere, darüber ein Schmetterling';
  @override
  String leavesEatenLabel(int count) => 'Gefressene Blätter: $count';
  @override
  String get loadFailed => 'Level konnten nicht geladen werden';
  @override
  String levelNotFound(int id) => 'Level $id nicht gefunden';
  @override
  String get home => 'Startseite';
  @override
  String get backToHome => 'Zurück zur Startseite';
  @override
  String get settings => 'Einstellungen';

  @override
  String ruleDescription(Set<LevelRule> rules) => [
        'Friss die Beeren der Reihe nach und besuche jedes Blatt einmal.',
        if (rules.contains(LevelRule.walls)) 'Zäune versperren den Weg.',
        if (rules.contains(LevelRule.tunnel)) 'Wer in einen Stamm kriecht, kommt am gleichfarbigen anderen Ende heraus.',
        if (rules.contains(LevelRule.slip)) 'Auf rutschigen Blättern wird nicht abgebogen.',
        if (rules.contains(LevelRule.curl)) 'Über Kringelblätter geht es nicht geradeaus.',
      ].join(' ');
  @override
  String get moveUndone => 'Zug zurückgenommen, kein Leben verloren.';
  @override
  String rejectMessage(RejectReason reason, {int? nextNumber}) => switch (reason) {
        RejectReason.outsideBoard => 'Das Feld kann nicht verlassen werden',
        RejectReason.notAdjacent => 'Die Raupe geht nur aufs Nachbarblatt',
        RejectReason.alreadyEaten => 'Dieses Blatt ist schon gefressen',
        RejectReason.blockedByFence => 'Der Zaun versperrt den Weg!',
        RejectReason.wrongBerry =>
          nextNumber == null ? 'Beeren werden der Reihe nach gefressen' : 'Zuerst Beere $nextNumber!',
        RejectReason.finishTooEarly => 'Die letzte Beere kommt zum Schluss',
        RejectReason.mustGoStraight => 'Rutschig: geradeaus, nicht abbiegen!',
        RejectReason.mustTurn => 'Kringelblatt: hier musst du abbiegen!',
      };
  @override
  String get hintNotice => 'Tipp: Die nächsten 3 Blätter leuchten';
  @override
  String leavesEaten(int eaten, int total) => 'Gefressene Blätter $eaten/$total';
  @override
  String levelsToButterfly(int count) =>
      count == 1 ? 'Noch 1 Level bis zum Schmetterling' : 'Noch $count Level bis zum Schmetterling';
  @override
  String get undo => 'Rückgängig';
  @override
  String get restart => 'Neu';
  @override
  String get hint => 'Tipp';
  @override
  String get undoHint => 'Letzten Schritt zurücknehmen';
  @override
  String get restartHint => 'Level neu starten';
  @override
  String get hintHint => 'Die nächsten drei Blätter zeigen';

  @override
  String levelComplete(int id) => 'Level $id geschafft';
  @override
  String get fieldCleared => 'Feld abgeerntet';
  @override
  String get plusButterfly => '+1 Schmetterling';
  @override
  String garden(int count, int slots) => 'Garten $count/$slots';
  @override
  String get continueLabel => 'Weiter';
  @override
  String get allLevelsDone => 'Alle Level geschafft';
  @override
  String get goToGarden => 'Zum Garten';
  @override
  String get cocoonImage => 'Das Feld ist abgefressen; aus dem Kokon in der Ecke fliegt ein Schmetterling';

  @override
  String get sound => 'Ton';
  @override
  String get vibration => 'Vibration';
  @override
  String get language => 'Sprache';
  @override
  String get phoneLanguage => 'Telefonsprache';
  @override
  String get restorePurchases => 'Käufe wiederherstellen';
  @override
  String get privacySettings => 'Datenschutzeinstellungen';
  @override
  String get privacyPolicy => 'Datenschutzerklärung';
  @override
  String version(String v) => 'Version $v';
  @override
  String get pricePlaceholder => '[PREIS]';

  @override
  String get tutorialLabel => 'Tutorial';
  @override
  String get tutorialDrag => 'Zieh mit dem Finger, die Raupe frisst mit!';
  @override
  String get tutorialRulesTitle => 'Zwei Regeln';
  @override
  String get tutorialRule1 => '1. Friss die Beeren in der Reihenfolge 1, 2, 3.';
  @override
  String get tutorialRule2 => '2. Besuche jedes Blatt genau einmal; ist das Feld leer, geht es in den Kokon.';
  @override
  String tutorialProgress(int count) => 'Tutorial · $count Level';
  @override
  String get newRuleLabel => 'Neue Regel';
  @override
  String ruleTitle(LevelRule rule) => switch (rule) {
        LevelRule.walls => 'Zäune',
        LevelRule.tunnel || LevelRule.numbers => 'Baumstamm-Tunnel',
        LevelRule.slip => 'Rutschige Blätter',
        LevelRule.curl => 'Kringelblätter',
      };
  @override
  String ruleExplain(LevelRule rule) => switch (rule) {
        LevelRule.walls => 'Über einen Zaun geht es nicht; lauf außen herum.',
        LevelRule.tunnel || LevelRule.numbers => 'Kriechst du in ein Ende eines hohlen Stamms, kommst du am anderen Ende mit derselben Farbe heraus.',
        LevelRule.slip => 'Auf einem Tropfenblatt kannst du nicht abbiegen; geh geradeaus und verlass es auf der gegenüberliegenden Seite.',
        LevelRule.curl => 'Über ein Blatt mit Kringelpfeil geht es nicht geradeaus; du musst nach links oder rechts abbiegen.',
      };
  @override
  String get gotIt => 'Verstanden';

  @override
  String gardenNumber(int number) => 'Garten $number';
  @override
  String butterfliesCount(int count, int slots) => '$count/$slots Schmetterlinge';
  @override
  String get gardenRule => 'Alle 3 Level kommt ein Schmetterling.';
  @override
  String get keepPlaying => 'Weiterspielen';
  @override
  String butterflyName(int index) => const ['Himmel', 'Rose', 'Zitrone', 'Lavendel', 'Koralle', 'Minze', 'Nacht', 'Blatt', 'Sand', 'Pflaume', 'Rost', 'Schnee'][index % 12];
  @override
  String butterflySemantic(String name) => 'Schmetterling $name';
  @override
  String lockedSlot(int levelId) => 'Kommt mit Level $levelId';

  @override
  String get purchasesInStoreVersion => 'In der Testversion gibt es keine Werbung; Käufe kommen mit der Store-Version';
  @override
  String get consentInStoreVersion => 'Werbe-Einwilligungen kommen mit der Store-Version';
  @override
  String get privacyPolicySoon => 'Die Datenschutzseite wird vorbereitet';

  @override
  String get leavesUnit => 'Blätter';
  @override
  String get loading => 'Blätter werden vorbereitet…';
  @override
  String get subtitle => 'Raupen-Rätsel';
  @override
  String plusLeaves(int count) => '+$count Blätter';
  @override
  String newSpecies(String name) => 'Neue Art: $name';
  @override
  String currentLanguage(String name) => 'Aktuell: $name';
  @override
  String get close => 'Schließen';
  @override
  String get removeAdsTagline => 'Keine Unterbrechung zwischen den Leveln – nur du und das Feld.';
  @override
  List<String> get adBenefits => ['Keine Werbung zwischen den Leveln', 'Einmalzahlung, kein Abo', 'Mit demselben Store-Konto wiederherstellbar'];
  @override
  String buyFor(String price) => 'Kaufen · $price';
  @override
  String get storeNote => 'Die Zahlung erfolgt über dein App-Store- oder Google-Play-Konto.';
  @override
  String get wingspan => 'Flügelspannweite';
  @override
  String get habitat => 'Lebensraum';
  @override
  String get funFact => 'Wusstest du?';
  @override
  String get collection => 'Sammlung';
  @override
  String earnedAt(int levelId) => 'In Level $levelId verdient';
  @override
  String get newBadge => 'Neu';
  @override
  String get nextSlot => 'Als Nächstes';
  @override
  String get butterflyLevel => 'Am Ende dieses Levels wartet ein Schmetterling';
  @override
  String regionName(int index) => const ['Die Wiese', 'Brombeerweg', 'Zaungarten', 'Falterwiese', 'Hohlstammhain', 'Moossteine', 'Schattenpfad', 'Bienenwiese', 'Tauhang', 'Flüsterwald', 'Zapfenhügel', 'Mondscheingarten', 'Efeuweg', 'Trockenbach', 'Gänseblümchenfeld', 'Pilzring', 'Windiger Grat', 'Bernsteinhain', 'Letzte Blüte', 'Falterreich'][(index - 1) % 20];
  @override
  String regionTag(int index) => 'REGION $index';
  @override
  String regionUnlocked(int index) => 'REGION $index FREI';
  @override
  String regionLockedHint(int levelId) => 'Öffnet sich nach Level $levelId';
  @override
  String get regionEnter => 'Los';
  @override
  String get regionLocked => 'Gesperrte Region';
}
