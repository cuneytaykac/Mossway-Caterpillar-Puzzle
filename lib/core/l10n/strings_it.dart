import '../../features/game/domain/reject_reason.dart';
import '../../features/level/domain/difficulty_tier.dart';
import '../../features/level/domain/level.dart';
import 'app_strings.dart';

/// Italiano
final class ItStrings extends AppStrings {
  const ItStrings();

  @override
  String get languageName => 'Italiano';

  @override
  String get homeTagline => 'Riposa la mente. Ogni foglia, una volta sola.';
  @override
  String get play => 'Gioca';
  @override
  String get playAgain => 'Gioca ancora';
  @override
  String level(int id) => 'Livello $id';
  @override
  String difficulty(DifficultyTier tier) => switch (tier) {
        DifficultyTier.easy => 'Facile',
        DifficultyTier.medium => 'Medio',
        DifficultyTier.hard => 'Difficile',
      };
  @override
  String get butterflyGarden => 'Giardino delle farfalle';
  @override
  String get removeAdsShort => 'Niente\npubblicità';
  @override
  String get removeAds => 'Rimuovi pubblicità';
  @override
  String ruleName(LevelRule rule) => switch (rule) {
        LevelRule.walls => 'recinti',
        LevelRule.tunnel => 'tunnel nei tronchi',
        LevelRule.slip => 'foglie scivolose',
        LevelRule.curl => 'foglie arricciate',
        LevelRule.numbers => '',
      };
  @override
  String newRuleAt(int levelId, LevelRule rule) => 'Nuova regola al livello $levelId: ${ruleName(rule)}';
  @override
  String newRuleNow(LevelRule rule) => 'Nuova regola in questo livello: ${ruleName(rule)}';
  @override
  String get heroImage => 'Un bruco sorridente su una grande foglia, una bacca davanti e una farfalla sopra';
  @override
  String leavesEatenLabel(int count) => 'Foglie mangiate: $count';
  @override
  String get loadFailed => 'Impossibile caricare i livelli';
  @override
  String levelNotFound(int id) => 'Livello $id non trovato';
  @override
  String get home => 'Home';
  @override
  String get backToHome => 'Torna alla home';
  @override
  String get settings => 'Impostazioni';

  @override
  String ruleDescription(Set<LevelRule> rules) => [
        'Mangia le bacche in ordine e passa una volta su ogni foglia.',
        if (rules.contains(LevelRule.walls)) 'I recinti bloccano il passaggio.',
        if (rules.contains(LevelRule.tunnel)) 'Chi entra in un tronco esce dall\'altra estremità dello stesso colore.',
        if (rules.contains(LevelRule.slip)) 'Sulle foglie scivolose non si gira.',
        if (rules.contains(LevelRule.curl)) 'Le foglie arricciate non si attraversano dritto.',
      ].join(' ');
  @override
  String get moveUndone => 'Mossa annullata, nessuna vita persa.';
  @override
  String rejectMessage(RejectReason reason, {int? nextNumber}) => switch (reason) {
        RejectReason.outsideBoard => 'Non si può uscire dal campo',
        RejectReason.notAdjacent => 'Il bruco passa solo alla foglia accanto',
        RejectReason.alreadyEaten => 'Questa foglia è già mangiata',
        RejectReason.blockedByFence => 'Il recinto blocca il passaggio!',
        RejectReason.wrongBerry =>
          nextNumber == null ? 'Le bacche si mangiano in ordine' : 'Prima la bacca $nextNumber!',
        RejectReason.finishTooEarly => 'L\'ultima bacca va lasciata per ultima',
        RejectReason.mustGoStraight => 'Foglia scivolosa: dritto, senza girare!',
        RejectReason.mustTurn => 'Foglia arricciata: qui devi girare!',
      };
  @override
  String get hintNotice => 'Indizio: le prossime 3 foglie brillano';
  @override
  String leavesEaten(int eaten, int total) => 'Foglie mangiate $eaten/$total';
  @override
  String levelsToButterfly(int count) =>
      count == 1 ? 'Farfalla tra 1 livello' : 'Farfalla tra $count livelli';
  @override
  String get undo => 'Annulla';
  @override
  String get restart => 'Ricomincia';
  @override
  String get hint => 'Indizio';
  @override
  String get undoHint => 'Annulla l\'ultimo passo';
  @override
  String get restartHint => 'Ricomincia il livello';
  @override
  String get hintHint => 'Mostra le prossime tre foglie';

  @override
  String levelComplete(int id) => 'Livello $id completato';
  @override
  String get fieldCleared => 'Campo ripulito';
  @override
  String get plusButterfly => '+1 farfalla';
  @override
  String garden(int count, int slots) => 'Giardino $count/$slots';
  @override
  String get continueLabel => 'Continua';
  @override
  String get allLevelsDone => 'Tutti i livelli completati';
  @override
  String get goToGarden => 'Vai al giardino';
  @override
  String get cocoonImage => 'Il campo è tutto mangiato; una farfalla esce in volo dal bozzolo nell\'angolo';

  @override
  String get sound => 'Suono';
  @override
  String get vibration => 'Vibrazione';
  @override
  String get language => 'Lingua';
  @override
  String get phoneLanguage => 'Lingua del telefono';
  @override
  String get restorePurchases => 'Ripristina acquisti';
  @override
  String get privacySettings => 'Impostazioni privacy';
  @override
  String get privacyPolicy => 'Informativa sulla privacy';
  @override
  String version(String v) => 'Versione $v';
  @override
  String get pricePlaceholder => '[PREZZO]';

  @override
  String get tutorialLabel => 'Tutorial';
  @override
  String get tutorialDrag => 'Trascina il dito, il bruco mangia!';
  @override
  String get tutorialRulesTitle => 'Due regole';
  @override
  String get tutorialRule1 => '1. Mangia le bacche in ordine: 1, 2, 3.';
  @override
  String get tutorialRule2 => '2. Passa una sola volta su ogni foglia; finito il campo, entri nel bozzolo.';
  @override
  String tutorialProgress(int count) => 'Tutorial · $count livelli';
  @override
  String get newRuleLabel => 'Nuova regola';
  @override
  String ruleTitle(LevelRule rule) => switch (rule) {
        LevelRule.walls => 'Recinti',
        LevelRule.tunnel || LevelRule.numbers => 'Tunnel nei tronchi',
        LevelRule.slip => 'Foglie scivolose',
        LevelRule.curl => 'Foglie arricciate',
      };
  @override
  String ruleExplain(LevelRule rule) => switch (rule) {
        LevelRule.walls => 'Non si attraversa un recinto; giraci intorno.',
        LevelRule.tunnel || LevelRule.numbers => 'Entra da un\'estremità di un tronco cavo e uscirai dall\'altra dello stesso colore.',
        LevelRule.slip => 'Su una foglia con le gocce non puoi girare: attraversala dritto ed esci dal lato opposto.',
        LevelRule.curl => 'Una foglia con la freccia arricciata non si attraversa dritto; devi girare a sinistra o a destra.',
      };
  @override
  String get gotIt => 'Capito';

  @override
  String gardenNumber(int number) => 'Giardino $number';
  @override
  String butterfliesCount(int count, int slots) => '$count/$slots farfalle';
  @override
  String get gardenRule => 'Ogni 3 livelli arriva una farfalla.';
  @override
  String get keepPlaying => 'Continua a giocare';
  @override
  String butterflyName(int index) => const ['Cielo', 'Rosa', 'Limone', 'Lavanda', 'Corallo', 'Menta', 'Notte', 'Foglia', 'Sabbia', 'Prugna', 'Ruggine', 'Neve'][index % 12];
  @override
  String butterflySemantic(String name) => 'Farfalla $name';
  @override
  String lockedSlot(int levelId) => 'Arriva con il livello $levelId';

  @override
  String get purchasesInStoreVersion => 'Nessuna pubblicità nella versione di prova; gli acquisti arrivano con la versione dello store';
  @override
  String get consentInStoreVersion => 'Le impostazioni di consenso pubblicitario arrivano con la versione dello store';
  @override
  String get privacyPolicySoon => 'La pagina dell\'informativa sulla privacy è in preparazione';

  @override
  String get leavesUnit => 'foglie';
  @override
  String get loading => 'Preparo le foglie…';
  @override
  String get subtitle => 'Puzzle del bruco';
  @override
  String plusLeaves(int count) => '+$count foglie';
  @override
  String newSpecies(String name) => 'Nuova specie: $name';
  @override
  String currentLanguage(String name) => 'Ora: $name';
  @override
  String get close => 'Chiudi';
  @override
  String get removeAdsTagline => 'Nessuna interruzione tra i livelli: solo tu e il campo.';
  @override
  List<String> get adBenefits => ['Niente pubblicità tra i livelli', 'Pagamento unico, nessun abbonamento', 'Ripristinabile con lo stesso account dello store'];
  @override
  String buyFor(String price) => 'Acquista · $price';
  @override
  String get storeNote => 'Il pagamento viene addebitato sul tuo account App Store o Google Play.';
  @override
  String get wingspan => 'Apertura alare';
  @override
  String get habitat => 'Dove vive';
  @override
  String get funFact => 'Curiosità';
  @override
  String get collection => 'Collezione';
  @override
  String earnedAt(int levelId) => 'Ottenuta al livello $levelId';
  @override
  String get newBadge => 'Nuova';
  @override
  String get nextSlot => 'Prossima';
  @override
  String get butterflyLevel => 'Alla fine di questo livello ti aspetta una farfalla';
  @override
  String regionName(int index) => const ['Il Prato', 'Via dei More', 'Giardino Cintato', 'Piana delle Farfalle', 'Bosco dei Tronchi', 'Pietre Muschiose', 'Sentiero Ombroso', 'Prato delle Api', 'Pendio di Rugiada', 'Bosco dei Sussurri', 'Collina delle Pigne', 'Giardino Lunare', 'Via dell\'Edera', 'Torrente Secco', 'Campo di Margherite', 'Cerchio di Funghi', 'Cresta Ventosa', 'Bosco d\'Ambra', 'Ultimo Fiore', 'Regno delle Farfalle'][(index - 1) % 20];
  @override
  String regionTag(int index) => 'REGIONE $index';
  @override
  String regionUnlocked(int index) => 'REGIONE $index APERTA';
  @override
  String regionLockedHint(int levelId) => 'Si apre dopo il livello $levelId';
  @override
  String get regionEnter => 'Inizia';
  @override
  String get regionLocked => 'Regione bloccata';
}
