import '../../features/game/domain/reject_reason.dart';
import '../../features/level/domain/difficulty_tier.dart';
import '../../features/level/domain/level.dart';
import 'app_strings.dart';

/// English
final class EnStrings extends AppStrings {
  const EnStrings();

  @override
  String get languageName => 'English';

  @override
  String get homeTagline => 'Rest your mind. Every leaf, just once.';
  @override
  String get play => 'Play';
  @override
  String get playAgain => 'Play again';
  @override
  String level(int id) => 'Level $id';
  @override
  String difficulty(DifficultyTier tier) => switch (tier) {
        DifficultyTier.easy => 'Easy',
        DifficultyTier.medium => 'Medium',
        DifficultyTier.hard => 'Hard',
      };
  @override
  String get butterflyGarden => 'Butterfly garden';
  @override
  String get removeAdsShort => 'No\nads';
  @override
  String get removeAds => 'Remove ads';
  @override
  String ruleName(LevelRule rule) => switch (rule) {
        LevelRule.walls => 'fences',
        LevelRule.tunnel => 'log tunnels',
        LevelRule.slip => 'slippery leaves',
        LevelRule.curl => 'curly leaves',
        LevelRule.numbers => '',
      };
  @override
  String newRuleAt(int levelId, LevelRule rule) => 'New rule at level $levelId: ${ruleName(rule)}';
  @override
  String newRuleNow(LevelRule rule) => 'New rule in this level: ${ruleName(rule)}';
  @override
  String get heroImage => 'A smiling caterpillar on a large leaf, a berry in front, a butterfly above';
  @override
  String leavesEatenLabel(int count) => 'Leaves eaten: $count';
  @override
  String get loadFailed => 'Levels could not be loaded';
  @override
  String levelNotFound(int id) => 'Level $id not found';
  @override
  String get home => 'Home';
  @override
  String get backToHome => 'Back to home';
  @override
  String get settings => 'Settings';

  @override
  String ruleDescription(Set<LevelRule> rules) => [
        'Eat the berries in order and visit every leaf once.',
        if (rules.contains(LevelRule.walls)) 'Fences block the way.',
        if (rules.contains(LevelRule.tunnel)) 'Crawl into a log and you come out of the other end with the same colour.',
        if (rules.contains(LevelRule.slip)) 'You can\'t turn on a slippery leaf.',
        if (rules.contains(LevelRule.curl)) 'You can\'t go straight across a curly leaf.',
      ].join(' ');
  @override
  String get moveUndone => 'Move undone, no lives lost.';
  @override
  String rejectMessage(RejectReason reason, {int? nextNumber}) => switch (reason) {
        RejectReason.outsideBoard => 'You can\'t leave the field',
        RejectReason.notAdjacent => 'The caterpillar only moves to a neighboring leaf',
        RejectReason.alreadyEaten => 'This leaf is already eaten',
        RejectReason.blockedByFence => 'The fence blocks the way!',
        RejectReason.wrongBerry =>
          nextNumber == null ? 'Berries are eaten in order' : 'Berry $nextNumber comes first!',
        RejectReason.finishTooEarly => 'The last berry comes last',
        RejectReason.mustGoStraight => 'Slippery leaf: go straight, no turning!',
        RejectReason.mustTurn => 'Curly leaf: you must turn here!',
      };
  @override
  String get hintNotice => 'Hint: the next 3 leaves are glowing';
  @override
  String leavesEaten(int eaten, int total) => 'Leaves eaten $eaten/$total';
  @override
  String levelsToButterfly(int count) =>
      count == 1 ? '1 level to a butterfly' : '$count levels to a butterfly';
  @override
  String get undo => 'Undo';
  @override
  String get restart => 'Restart';
  @override
  String get hint => 'Hint';
  @override
  String get undoHint => 'Undo the last step';
  @override
  String get restartHint => 'Restart the level';
  @override
  String get hintHint => 'Show the next three leaves';

  @override
  String levelComplete(int id) => 'Level $id done';
  @override
  String get fieldCleared => 'Field cleared';
  @override
  String get plusButterfly => '+1 butterfly';
  @override
  String garden(int count, int slots) => 'Garden $count/$slots';
  @override
  String get continueLabel => 'Continue';
  @override
  String get allLevelsDone => 'All levels done';
  @override
  String get goToGarden => 'Go to garden';
  @override
  String get cocoonImage => 'The field is fully eaten; a butterfly flies out of the cocoon in the corner';

  @override
  String get sound => 'Sound';
  @override
  String get vibration => 'Vibration';
  @override
  String get language => 'Language';
  @override
  String get phoneLanguage => 'Phone language';
  @override
  String get restorePurchases => 'Restore purchases';
  @override
  String get privacySettings => 'Privacy settings';
  @override
  String get privacyPolicy => 'Privacy policy';
  @override
  String version(String v) => 'Version $v';
  @override
  String get pricePlaceholder => '[PRICE]';

  @override
  String get tutorialLabel => 'Tutorial';
  @override
  String get tutorialDrag => 'Drag your finger and let the caterpillar eat!';
  @override
  String get tutorialRulesTitle => 'Two rules';
  @override
  String get tutorialRule1 => '1. Eat the berries in order: 1, 2, 3.';
  @override
  String get tutorialRule2 => '2. Visit every leaf exactly once; when the field is done, you enter the cocoon.';
  @override
  String tutorialProgress(int count) => 'Tutorial · $count levels';
  @override
  String get newRuleLabel => 'New rule';
  @override
  String ruleTitle(LevelRule rule) => switch (rule) {
        LevelRule.walls => 'Fences',
        LevelRule.tunnel || LevelRule.numbers => 'Log tunnels',
        LevelRule.slip => 'Slippery leaves',
        LevelRule.curl => 'Curly leaves',
      };
  @override
  String ruleExplain(LevelRule rule) => switch (rule) {
        LevelRule.walls => 'You can\'t cross an edge with a fence; go around it.',
        LevelRule.tunnel || LevelRule.numbers => 'Crawl into one end of a hollow log and you pop out of the other end with the same colour.',
        LevelRule.slip => 'Dewy leaves are slippery: you can\'t turn on them, so cross straight and leave on the opposite side.',
        LevelRule.curl => 'You can\'t go straight across a curly-arrow leaf; you must turn left or right.',
      };
  @override
  String get gotIt => 'Got it';

  @override
  String gardenNumber(int number) => 'Garden $number';
  @override
  String butterfliesCount(int count, int slots) => '$count/$slots butterflies';
  @override
  String get gardenRule => 'A butterfly arrives every 3 levels.';
  @override
  String get keepPlaying => 'Keep playing';
  @override
  String butterflyName(int index) => const ['Sky', 'Rose', 'Lemon', 'Lavender', 'Coral', 'Mint', 'Night', 'Leaf', 'Sand', 'Plum', 'Rust', 'Snow'][index % 12];
  @override
  String butterflySemantic(String name) => '$name butterfly';
  @override
  String lockedSlot(int levelId) => 'Arrives with level $levelId';

  @override
  String get purchasesInStoreVersion => 'No ads in the test version; purchases arrive in the store version';
  @override
  String get consentInStoreVersion => 'Ad consent settings arrive in the store version';
  @override
  String get privacyPolicySoon => 'The privacy policy page is being prepared';

  @override
  String get leavesUnit => 'leaves';
  @override
  String get loading => 'Preparing the leaves…';
  @override
  String get subtitle => 'Caterpillar Puzzle';
  @override
  String plusLeaves(int count) => '+$count leaves';
  @override
  String newSpecies(String name) => 'New species: $name';
  @override
  String currentLanguage(String name) => 'Now: $name';
  @override
  String get close => 'Close';
  @override
  String get removeAdsTagline => 'No interruptions between levels — just you and the field.';
  @override
  List<String> get adBenefits => ['No ads between levels', 'One-time payment, no subscription', 'Restorable on the same store account'];
  @override
  String buyFor(String price) => 'Buy · $price';
  @override
  String get storeNote => 'Payment is taken from your App Store or Google Play account.';
  @override
  String get wingspan => 'Wingspan';
  @override
  String get habitat => 'Where it lives';
  @override
  String get funFact => 'Fun fact';
  @override
  String get collection => 'Collection';
  @override
  String earnedAt(int levelId) => 'Earned in level $levelId';
  @override
  String get newBadge => 'New';
  @override
  String get nextSlot => 'Next';
  @override
  String get butterflyLevel => 'A butterfly waits at the end of this level';
  @override
  String regionName(int index) => const ['The Meadow', 'Bramble Lane', 'Fenced Garden', 'Butterfly Flats', 'Hollow Log Grove', 'Mossy Stones', 'Shaded Path', 'Bee Meadow', 'Dewy Slope', 'Whisper Wood', 'Pinecone Hill', 'Moonlit Garden', 'Ivy Way', 'Dry Creek', 'Daisy Field', 'Mushroom Ring', 'Windy Ridge', 'Amber Grove', 'The Last Bloom', 'Butterfly Realm'][(index - 1) % 20];
  @override
  String regionTag(int index) => 'REGION $index';
  @override
  String regionUnlocked(int index) => 'REGION $index UNLOCKED';
  @override
  String regionLockedHint(int levelId) => 'Opens when level $levelId is done';
  @override
  String get regionEnter => 'Start';
  @override
  String get regionLocked => 'Locked region';
}
