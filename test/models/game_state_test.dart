import 'package:flutter_test/flutter_test.dart';
import 'package:anglera/app_core/models/collection_entry.dart';
import 'package:anglera/app_core/models/game_state.dart';
import 'package:anglera/data/catalog.dart';

GameReady _state({
  Map<String, CollectionEntry>? collection,
  Map<String, int>? upgrades,
  int pirateFrags = 1,
  int bermudaFrags = 1,
}) => GameReady(
  pearls: 0, gems: 0, pirateFrags: pirateFrags, bermudaFrags: bermudaFrags,
  onboarded: true, reducedMotion: false,
  playerName: 'Diver', avatarPath: null, soundEnabled: true,
  completionShown: false,
  divesUsed: 0, divesMax: 3, divesCap: 5, bonusDives: 0,
  lastReset: '2026-6-11', lastLogin: '2026-6-11', claimedToday: false,
  selectedZoneId: 'reef',
  upgrades: upgrades ?? {for (final k in kUpgrades.keys) k: 10},
  collection: collection ??
      {for (final k in kItems.keys) k: const CollectionEntry(count: 1, firstFoundMs: 0)},
  history: [],
);

void main() {
  test('isGameComplete true when all conditions met', () {
    expect(_state().isGameComplete, isTrue);
  });

  test('isGameComplete false when one item missing', () {
    final partial = {
      for (final k in kItems.keys.skip(1))
        k: const CollectionEntry(count: 1, firstFoundMs: 0),
    };
    expect(_state(collection: partial).isGameComplete, isFalse);
  });

  test('isGameComplete false when one upgrade below max', () {
    final upgrades = {for (final k in kUpgrades.keys) k: 10}..['hull'] = 9;
    expect(_state(upgrades: upgrades).isGameComplete, isFalse);
  });

  test('isGameComplete false when a fragment is missing', () {
    expect(_state(pirateFrags: 0).isGameComplete, isFalse);
    expect(_state(bermudaFrags: 0).isGameComplete, isFalse);
  });
}
