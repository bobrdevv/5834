import 'dart:math';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../app_core/app_constants/test_mode.dart';
import '../../data/catalog.dart';
import 'collection_entry.dart';
import 'history_entry.dart';

part 'game_state.freezed.dart';
part 'game_state.g.dart';

@freezed
sealed class GameState with _$GameState {
  const factory GameState.loading() = GameLoading;
  const factory GameState.error({required String message}) = GameError;
  const factory GameState.ready({
    required int pearls,
    required int gems,
    required int pirateFrags,
    required int bermudaFrags,
    required bool onboarded,
    required bool reducedMotion,
    required String playerName,
    String? avatarPath,
    required bool soundEnabled,
    required bool completionShown,
    required int divesUsed,
    required int divesMax,
    required int divesCap,
    required int bonusDives,
    required String lastReset,
    required String lastLogin,
    required bool claimedToday,
    required String selectedZoneId,
    required Map<String, int> upgrades,
    required Map<String, CollectionEntry> collection,
    required List<HistoryEntry> history,
  }) = GameReady;

  factory GameState.fromJson(Map<String, dynamic> json) =>
      _$GameStateFromJson(json);
}

extension GameReadyX on GameReady {
  int get divesLeft => kTestMode ? 999 : max(0, (divesMax + bonusDives) - divesUsed);
  int get totalUpgradeLevel => upgrades.values.fold(0, (a, b) => a + b);
  int get subStage => ((totalUpgradeLevel - 5) / 7.5).floor().clamp(0, 5);

  bool get isGameComplete =>
      collection.length >= kItems.length &&
      kUpgrades.keys.every((k) => upgradeLevel(k) >= 10) &&
      pirateFrags >= 1 &&
      bermudaFrags >= 1;

  int upgradeLevel(String key) => upgrades[key] ?? 1;

  int upgradeEffect(String key) {
    final lvl = upgradeLevel(key);
    switch (key) {
      case 'hull':
        return 300 + lvl * 90;
      case 'sonar':
        return ((lvl - 1) * 14).round();
      case 'oxygen':
        return min(5, 1 + ((lvl - 1) / 2).floor());
      case 'scanner':
        return (10 + (lvl - 1) * 4.5).round();
      case 'cargo':
        return 2 + ((lvl - 1) / 2).floor();
      default:
        return 0;
    }
  }

  int nextUpgradeCost(String key) {
    final model = kUpgrades[key]!;
    final nextLvl = upgradeLevel(key) + 1;
    return (model.base * _pow(model.growth, nextLvl - 1)).round();
  }

  double _pow(double base, int exp) {
    double result = 1.0;
    for (int i = 0; i < exp; i++) {
      result *= base;
    }
    return result;
  }

  bool isZoneUnlocked(String zoneId) {
    final zone = kZones[zoneId];
    if (zone == null) return false;
    final unlock = zone.unlock;
    if (unlock == 'start') return true;
    final parts = unlock.split(' ');
    if (parts[0] == 'items') return collection.length >= int.parse(parts[1]);
    if (parts[0] == 'upgrade') return upgradeLevel(parts[1]) >= int.parse(parts[2]);
    if (parts[0] == 'pirate_frag') return pirateFrags >= int.parse(parts[1]);
    if (parts[0] == 'bermuda_frag') return bermudaFrags >= int.parse(parts[1]);
    return false;
  }

  String unlockRequirementText(String zoneId) {
    final zone = kZones[zoneId]!;
    final parts = zone.unlock.split(' ');
    if (parts[0] == 'items') return 'Discover ${parts[1]} species to unlock';
    if (parts[0] == 'upgrade') {
      final up = kUpgrades[parts[1]]!;
      return 'Requires ${up.name} Lv.${parts[2]}';
    }
    if (parts[0] == 'pirate_frag') return 'Find a Map Fragment in Pirate Bay';
    if (parts[0] == 'bermuda_frag') return 'Find a Map Fragment in Bermuda Sector';
    return '';
  }
}
