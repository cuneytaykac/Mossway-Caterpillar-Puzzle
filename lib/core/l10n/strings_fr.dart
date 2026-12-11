import '../../features/game/domain/reject_reason.dart';
import '../../features/level/domain/difficulty_tier.dart';
import '../../features/level/domain/level.dart';
import 'app_strings.dart';

/// Français
final class FrStrings extends AppStrings {
  const FrStrings();

  @override
  String get languageName => 'Français';

  @override
  String get homeTagline => 'Repose ton esprit. Chaque feuille, une seule fois.';
  @override
  String get play => 'Jouer';
  @override
  String get playAgain => 'Rejouer';
  @override
  String level(int id) => 'Niveau $id';
  @override
  String difficulty(DifficultyTier tier) => switch (tier) {
        DifficultyTier.easy => 'Facile',
        DifficultyTier.medium => 'Moyen',
        DifficultyTier.hard => 'Difficile',
      };
  @override
  String get butterflyGarden => 'Jardin aux papillons';
  @override
  String get removeAdsShort => 'Sans\npub';
  @override
  String get removeAds => 'Supprimer les pubs';
  @override
  String ruleName(LevelRule rule) => switch (rule) {
        LevelRule.walls => 'clôtures',
        LevelRule.tunnel => 'tunnels de bûche',
        LevelRule.slip => 'feuilles glissantes',
        LevelRule.curl => 'feuilles enroulées',
        LevelRule.numbers => '',
      };
  @override
  String newRuleAt(int levelId, LevelRule rule) => 'Nouvelle règle au niveau $levelId : ${ruleName(rule)}';
  @override
  String newRuleNow(LevelRule rule) => 'Nouvelle règle dans ce niveau : ${ruleName(rule)}';
  @override
  String get heroImage => 'Une chenille souriante sur une grande feuille, une baie devant, un papillon au-dessus';
  @override
  String leavesEatenLabel(int count) => 'Feuilles mangées : $count';
  @override
  String get loadFailed => 'Impossible de charger les niveaux';
  @override
  String levelNotFound(int id) => 'Niveau $id introuvable';
  @override
  String get home => 'Accueil';
  @override
  String get backToHome => 'Retour à l\'accueil';
  @override
  String get settings => 'Réglages';

  @override
  String ruleDescription(Set<LevelRule> rules) => [
        'Mange les baies dans l\'ordre et passe une fois sur chaque feuille.',
        if (rules.contains(LevelRule.walls)) 'Les clôtures bloquent le passage.',
        if (rules.contains(LevelRule.tunnel)) 'Qui entre dans une bûche ressort par l\'autre bout de même couleur.',
        if (rules.contains(LevelRule.slip)) 'On ne tourne pas sur une feuille glissante.',
        if (rules.contains(LevelRule.curl)) 'On ne traverse pas tout droit une feuille enroulée.',
      ].join(' ');
  @override
  String get moveUndone => 'Coup annulé, aucune vie perdue.';
  @override
  String rejectMessage(RejectReason reason, {int? nextNumber}) => switch (reason) {
        RejectReason.outsideBoard => 'Impossible de sortir du champ',
        RejectReason.notAdjacent => 'La chenille ne passe qu\'à la feuille voisine',
        RejectReason.alreadyEaten => 'Cette feuille est déjà mangée',
        RejectReason.blockedByFence => 'La clôture bloque le passage !',
        RejectReason.wrongBerry =>
          nextNumber == null ? 'Les baies se mangent dans l\'ordre' : 'D\'abord la baie $nextNumber !',
        RejectReason.finishTooEarly => 'La dernière baie se mange en dernier',
        RejectReason.mustGoStraight => 'Feuille glissante : tout droit, sans tourner !',
        RejectReason.mustTurn => 'Feuille enroulée : il faut tourner ici !',
      };
  @override
  String get hintNotice => 'Indice : les 3 prochaines feuilles brillent';
  @override
  String leavesEaten(int eaten, int total) => 'Feuilles mangées $eaten/$total';
  @override
  String levelsToButterfly(int count) =>
      count == 1 ? 'Papillon dans 1 niveau' : 'Papillon dans $count niveaux';
  @override
  String get undo => 'Annuler';
  @override
  String get restart => 'Recommencer';
  @override
  String get hint => 'Indice';
  @override
  String get undoHint => 'Annuler le dernier pas';
  @override
  String get restartHint => 'Recommencer le niveau';
  @override
  String get hintHint => 'Montrer les trois prochaines feuilles';

  @override
  String levelComplete(int id) => 'Niveau $id terminé';
  @override
  String get fieldCleared => 'Champ dévoré';
  @override
  String get plusButterfly => '+1 papillon';
  @override
  String garden(int count, int slots) => 'Jardin $count/$slots';
  @override
  String get continueLabel => 'Continuer';
  @override
  String get allLevelsDone => 'Tous les niveaux terminés';
  @override
  String get goToGarden => 'Aller au jardin';
  @override
  String get cocoonImage => 'Le champ est entièrement mangé ; un papillon s\'envole du cocon dans le coin';

  @override
  String get sound => 'Son';
  @override
  String get vibration => 'Vibrations';
  @override
  String get language => 'Langue';
  @override
  String get phoneLanguage => 'Langue du téléphone';
  @override
  String get restorePurchases => 'Restaurer les achats';
  @override
  String get privacySettings => 'Réglages de confidentialité';
  @override
  String get privacyPolicy => 'Politique de confidentialité';
  @override
  String version(String v) => 'Version $v';
  @override
  String get pricePlaceholder => '[PRIX]';

  @override
  String get tutorialLabel => 'Tutoriel';
  @override
  String get tutorialDrag => 'Glisse ton doigt, la chenille mange !';
  @override
  String get tutorialRulesTitle => 'Deux règles';
  @override
  String get tutorialRule1 => '1. Mange les baies dans l\'ordre : 1, 2, 3.';
  @override
  String get tutorialRule2 => '2. Passe une seule fois sur chaque feuille ; champ fini, direction le cocon.';
  @override
  String tutorialProgress(int count) => 'Tutoriel · $count niveaux';
  @override
  String get newRuleLabel => 'Nouvelle règle';
  @override
  String ruleTitle(LevelRule rule) => switch (rule) {
        LevelRule.walls => 'Clôtures',
        LevelRule.tunnel || LevelRule.numbers => 'Tunnels de bûche',
        LevelRule.slip => 'Feuilles glissantes',
        LevelRule.curl => 'Feuilles enroulées',
      };
  @override
  String ruleExplain(LevelRule rule) => switch (rule) {
        LevelRule.walls => 'On ne traverse pas une clôture ; contourne-la.',
        LevelRule.tunnel || LevelRule.numbers => 'Entre par un bout d\'une bûche creuse et tu ressors par l\'autre bout de la même couleur.',
        LevelRule.slip => 'Sur une feuille couverte de gouttes, impossible de tourner : traverse tout droit et sors du côté opposé.',
        LevelRule.curl => 'On ne peut pas traverser tout droit une feuille à flèche enroulée ; tourne à gauche ou à droite.',
      };
  @override
  String get gotIt => 'Compris';

  @override
  String gardenNumber(int number) => 'Jardin $number';
  @override
  String butterfliesCount(int count, int slots) => '$count/$slots papillons';
  @override
  String get gardenRule => 'Un papillon arrive tous les 3 niveaux.';
  @override
  String get keepPlaying => 'Continuer à jouer';
  @override
  String butterflyName(int index) => const ['Ciel', 'Rose', 'Citron', 'Lavande', 'Corail', 'Menthe', 'Nuit', 'Feuille', 'Sable', 'Prune', 'Rouille', 'Neige'][index % 12];
  @override
  String butterflySemantic(String name) => 'Papillon $name';
  @override
  String lockedSlot(int levelId) => 'Arrive avec le niveau $levelId';

  @override
  String get purchasesInStoreVersion => 'Pas de pub dans la version test ; les achats arrivent avec la version boutique';
  @override
  String get consentInStoreVersion => 'Les réglages de consentement publicitaire arrivent avec la version boutique';
  @override
  String get privacyPolicySoon => 'La page de politique de confidentialité est en préparation';

  @override
  String get leavesUnit => 'feuilles';
  @override
  String get loading => 'Préparation des feuilles…';
  @override
  String get subtitle => 'Puzzle de la chenille';
  @override
  String plusLeaves(int count) => '+$count feuilles';
  @override
  String newSpecies(String name) => 'Nouvelle espèce : $name';
  @override
  String currentLanguage(String name) => 'Actuelle : $name';
  @override
  String get close => 'Fermer';
  @override
  String get removeAdsTagline => 'Aucune interruption entre les niveaux, juste toi et le champ.';
  @override
  List<String> get adBenefits => ['Pas de pub entre les niveaux', 'Paiement unique, sans abonnement', 'Restaurable avec le même compte de la boutique'];
  @override
  String buyFor(String price) => 'Acheter · $price';
  @override
  String get storeNote => 'Le paiement est prélevé sur ton compte App Store ou Google Play.';
  @override
  String get wingspan => 'Envergure';
  @override
  String get habitat => 'Où il vit';
  @override
  String get funFact => 'Le savais-tu ?';
  @override
  String get collection => 'Collection';
  @override
  String earnedAt(int levelId) => 'Gagné au niveau $levelId';
  @override
  String get newBadge => 'Nouveau';
  @override
  String get nextSlot => 'Suivant';
  @override
  String get butterflyLevel => 'Un papillon t\'attend à la fin de ce niveau';
  @override
  String regionName(int index) => const ['La Prairie', 'Chemin des Mûres', 'Jardin Clôturé', 'Plaine des Papillons', 'Bosquet des Troncs', 'Pierres Moussues', 'Sentier Ombragé', 'Prairie des Abeilles', 'Pente de Rosée', 'Bois des Murmures', 'Colline des Pommes de Pin', 'Jardin de Lune', 'Chemin du Lierre', 'Ruisseau Sec', 'Champ de Marguerites', 'Cercle de Champignons', 'Crête Venteuse', 'Bosquet d\'Ambre', 'Dernière Floraison', 'Royaume des Papillons'][(index - 1) % 20];
  @override
  String regionTag(int index) => 'RÉGION $index';
  @override
  String regionUnlocked(int index) => 'RÉGION $index OUVERTE';
  @override
  String regionLockedHint(int levelId) => 'S\'ouvre après le niveau $levelId';
  @override
  String get regionEnter => 'C\'est parti';
  @override
  String get regionLocked => 'Région verrouillée';
}
