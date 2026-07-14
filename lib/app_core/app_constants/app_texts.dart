import 'dart:io' show Platform;

abstract final class AppTexts {
  static const appName        = 'Anglera';
  static const appNameAndroid = 'DeepLoot';
  static String get platformAppName => Platform.isIOS ? appName : appNameAndroid;
  static const defaultPlayerName = 'Diver';

  static const testModeBadge  = 'TEST MODE';
  static const deepSeaLoot    = 'Deep Sea Loot';
  static const dive           = 'DIVE';
  static const noDives        = 'NO DIVES';
  static const collectHaul    = 'Collect haul';
  static const diveAgain      = 'Dive again';
  static const investigate    = 'Investigate';
  static const expeditionComplete = 'Expedition complete';
  static const randomEvent    = 'Random Event';
  static const startDiving    = 'Start diving';
  static const next           = 'Next';
  static const skip           = 'Skip';
  static const oceanMap       = 'Ocean Map';
  static const chooseDescent  = 'Choose your descent';
  static const collection     = 'Collection';
  static const upgrades       = 'Upgrades';
  static const engineeringBay = 'Engineering bay';
  static const journal        = 'Journal';
  static const captainsLog    = "Captain's log";
  static const explore        = 'Explore';
  static const map            = 'Map';
  static const dailyChest     = 'Daily Chest';
  static const claimChest     = 'Claim';
  static const setSail        = 'Set sail from';

  static const upgradeMax     = 'MAX';
  static const buy            = 'BUY';
  static const selectedZone   = 'Selected zone';
  static const diveAgainQ     = 'Dive again';
  static const noMoreDives    = 'Come back tomorrow for more dives';
  static const refillNote     = 'Claim the Daily Chest for a bonus dive';

  static const onb1Eyebrow = 'Welcome aboard';
  static const onb1Title   = 'Dive into the deep';
  static const onb1Body    = 'Pick a zone, drop your submarine, and descend through the dark in search of sunken treasure.';
  static const onb2Eyebrow = 'Every dive counts';
  static const onb2Title   = 'Haul up the loot';
  static const onb2Body    = 'Creatures, coins, relics — each find earns Pearls and fills your Collection. The rarer the catch, the brighter it glows.';
  static const onb3Eyebrow = 'Go deeper';
  static const onb3Title   = 'Upgrade your sub';
  static const onb3Body    = 'Spend Pearls on the hull, sonar and cargo to reach deeper zones, surface rarer loot, and uncover what waits in the trench.';

  static const loadingStage0 = 'Charting the seabed…';
  static const loadingStage1 = 'Calibrating sonar array…';
  static const loadingStage2 = 'Pressurizing the hull…';
  static const loadingStage3 = 'Spinning up the engines…';

  static const tabExplore    = 'Explore';
  static const tabMap        = 'Map';
  static const tabCollection = 'Collection';
  static const tabUpgrades   = 'Upgrades';
  static const tabJournal    = 'Journal';

  static const gameCompleteTitle      = 'Game Complete!';
  static const gameCompleteBody       = 'You charted every depth, found every creature and relic, and mastered the submarine. The ocean holds no more secrets from you, Captain.';
  static const gameCompleteCollection = 'Collection';
  static const gameCompleteSub        = 'Submarine';
  static const gameCompleteFrags      = 'Map fragments';
  static const gameCompleteSubMax     = 'MAX';
  static const gameCompleteFragsAll   = '2/2';
  static const keepDiving             = 'Keep diving';

  static const profile             = 'Profile';
  static const editName            = 'Edit name';
  static const nameHint            = 'Your name';
  static const save                = 'Save';
  static const cancel              = 'Cancel';
  static const sounds              = 'Sounds';
  static const privacyPolicy       = 'Privacy Policy';
  static const termsOfUse          = 'Terms of Use';
  static const takePhoto           = 'Take photo';
  static const fromGallery         = 'From gallery';
  static const cameraDeniedMessage = 'No camera access';
  static const openSettings        = 'Settings';

  static const deleteProfile         = 'Delete profile';
  static const deleteProfileTitle    = 'Delete profile?';
  static const deleteProfileMessage  = 'This resets your photo, name and all game progress to default. This action cannot be undone.';
  static const deleteProfileConfirm  = 'Delete';

  static const settings      = 'Settings';
  static const sound         = 'Sound';
  static const haptics       = 'Haptics';

  static const achievements      = 'Achievements';
  static const firstDescent      = 'First Descent';
  static const reefNaturalist    = 'Reef Naturalist';
  static const treasureHunter    = 'Treasure Hunter';
  static const deepDiver         = 'Deep Diver';
  static const expeditionHistory = 'Expedition history';
  static const statExpeditions   = 'Expeditions';
  static const statSpecies       = 'Species & relics';
  static const statDeepest       = 'Deepest dive';
  static const statPearls        = 'Pearls earned';
  static const dayStreak         = 'Day streak';
  static const gemExchangeTitle  = 'Use a Gem?';
  static const gemExchangeBody   = 'Exchange 1 gem for 1 bonus dive.';
  static const gemExchangeButton = 'Exchange';
  static const gemCancel         = 'Cancel';

  static const gems              = 'Gems';
  static const fragments         = 'Fragments';
  static const fragComplete      = '2/2';
  static const newBadge          = 'NEW';
  static const undiscovered      = 'Undiscovered';
  static const maxDepth          = 'Max depth';
  static const lootPerDive       = 'Loot / dive';
  static const rareBoost         = 'Rare boost';

  static String upgradeEffect(String current, String next) => '$current  $next';
  static String stageLabel(int stage) => 'Stage ${stage + 1}/6';
  static String divesLeftLabel(int left, int max) => '$left of $max dives left today';
  static String tierLabel(int tier) => 'Tier $tier';
  static String setSailLabel(String zoneName) => 'Set sail — $zoneName';
  static String historyEntry(int depth, int itemCount, int pearls) => 'Depth ${depth}m · $itemCount items · +$pearls pearls';
  static String diveDepthZoneLabel(int depth, String zone) => 'Depth ${depth}m · $zone';
  static String itemCountLabel(int count) => '$count items';
  static String fragsGained(int frags) => '+$frags frag';
  static String pearlsGained(int pearls) => '+$pearls';
  static const chestRewardTitle = 'Today\'s Reward';
  static const chestBonusDive  = '+1 Bonus Dive';
  static const collectReward   = 'Collect';
  static String chestPearlsReward(int n) => '+$n Pearls';

  static String dayStreakLabel(int days) => 'Day $days streak';
  static String depthLabel(int depth) => '${depth}m';
  static String collectionProgress(int found, int total) => '$found/$total';
  static String countBadge(int count) => '×$count';
  static String rarityCategory(String rarity, String cat) => '$rarity · $cat';
  static String foundInZones(String zones) => 'Found in: $zones';

  static const lostConnectionTitle = 'No Signal';
  static const lostConnectionBody  = 'Check your connection\nand try again.';
  static const retry               = 'Try Again';

  static String categoryLabel(String key) {
    switch (key) {
      case 'all': return 'All';
      case 'creature': return 'Creatures';
      case 'treasure': return 'Treasures';
      case 'artifact': return 'Artifacts';
      case 'relic': return 'Relics';
      default: return key[0].toUpperCase() + key.substring(1);
    }
  }

  static String rarityLabel(String key) {
    switch (key) {
      case 'any': return 'Any';
      default: return key[0].toUpperCase() + key.substring(1);
    }
  }
}
