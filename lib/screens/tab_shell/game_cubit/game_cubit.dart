import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../app_core/app_constants/test_mode.dart';
import '../../../app_core/models/collection_entry.dart';
import '../../../app_core/models/dive_result.dart';
import '../../../app_core/models/game_state.dart';
import '../../../app_core/models/history_entry.dart';
import '../../../data/catalog.dart';
import '../../../data/dive_engine.dart';
import '../../../data/rng.dart';
import '../../../repositories/save_repository.dart';

class GameCubit extends Cubit<GameState> {
  GameCubit(this._repo, {void Function(bool)? onSoundEnabled})
      : _onSoundEnabled = onSoundEnabled,
        super(const GameState.loading());

  final SaveRepository _repo;
  final void Function(bool)? _onSoundEnabled;

  GameReady _withCompletionCheck(GameReady s) =>
      !s.completionShown && s.isGameComplete
          ? s.copyWith(completionShown: true)
          : s;

  Future<void> init() async {
    final loaded = await _repo.load();
    if (loaded is! GameReady) { emit(loaded); return; }
    final today = todayKey();
    GameReady state = loaded;
    bool changed = false;
    if (state.lastReset != today) {
      state = state.copyWith(
        divesUsed: 0, bonusDives: 0, claimedToday: false, lastReset: today,
      );
      changed = true;
    }
    if (state.lastLogin != today) {
      state = state.copyWith(lastLogin: today);
      changed = true;
    }
    final checked = _withCompletionCheck(state);
    if (!identical(checked, state)) {
      state = checked;
      changed = true;
    }
    emit(state);
    _onSoundEnabled?.call(state.soundEnabled);
    if (changed) await _repo.save(state);
  }

  DiveResult startDive() {
    if (this.state is! GameReady) throw StateError('startDive called before init');
    final state = this.state as GameReady;
    final zone = kZones[state.selectedZoneId] ?? kZones['reef']!;
    return resolveDive(
      zone: zone,
      upgrades: state.upgrades,
      collectionCounts: state.collection.map((k, v) => MapEntry(k, v.count)),
      diveIndex: state.divesUsed,
    );
  }

  Future<void> collectHaul(DiveResult result) async {
    if (this.state is! GameReady) return;
    final state = this.state as GameReady;
    final now = DateTime.now().millisecondsSinceEpoch;
    final newCollection = Map<String, CollectionEntry>.from(state.collection);

    for (final drop in result.items) {
      final existing = newCollection[drop.item.id];
      if (existing == null) {
        newCollection[drop.item.id] = CollectionEntry(count: 1, firstFoundMs: now);
      } else {
        newCollection[drop.item.id] = existing.copyWith(count: existing.count + 1);
      }
    }

    final entry = HistoryEntry(
      zoneId: result.zoneId,
      depth: result.depth,
      pearls: result.pearls,
      itemCount: result.items.length,
      timestampMs: now,
    );
    final history = [entry, ...state.history].take(40).toList();

    final next = _withCompletionCheck(state.copyWith(
      pearls: state.pearls + result.pearls,
      pirateFrags: result.zoneId == 'pirate' ? state.pirateFrags + result.frags : state.pirateFrags,
      bermudaFrags: result.zoneId == 'bermuda' ? state.bermudaFrags + result.frags : state.bermudaFrags,
      divesUsed: state.divesUsed + 1,
      gems: state.gems + result.gems,
      collection: newCollection,
      history: history,
    ));
    emit(next);
    await _repo.save(next);
  }

  Future<void> buyUpgrade(String key) async {
    if (this.state is! GameReady) return;
    final state = this.state as GameReady;
    final lvl = state.upgradeLevel(key);
    if (lvl >= 10) return;
    final cost = state.nextUpgradeCost(key);
    if (state.pearls < cost) return;
    final newUpgrades = Map<String, int>.from(state.upgrades)..[key] = lvl + 1;
    final next = _withCompletionCheck(state.copyWith(
      pearls: state.pearls - cost,
      upgrades: newUpgrades,
    ));
    emit(next);
    await _repo.save(next);
  }

  Future<void> claimDaily() async {
    if (this.state is! GameReady) return;
    final state = this.state as GameReady;
    if (state.claimedToday && !kTestMode) return;
    final cap = max(0, state.divesCap - state.divesMax);
    final extra = state.bonusDives < cap ? 1 : 0;
    final next = state.copyWith(
      claimedToday: true,
      pearls: state.pearls + 40,
      bonusDives: state.bonusDives + extra,
    );
    emit(next);
    await _repo.save(next);
  }

  Future<void> redeemGem() async {
    if (this.state is! GameReady) return;
    final state = this.state as GameReady;
    if (state.gems < 1) return;
    final next = state.copyWith(
      gems: state.gems - 1,
      bonusDives: state.bonusDives + 1,
    );
    emit(next);
    await _repo.save(next);
  }

  Future<void> selectZone(String id) async {
    if (this.state is! GameReady) return;
    final state = this.state as GameReady;
    if (!state.isZoneUnlocked(id)) return;
    final next = state.copyWith(selectedZoneId: id);
    emit(next);
    await _repo.save(next);
  }

  Future<void> completeOnboarding() async {
    if (this.state is! GameReady) return;
    final state = this.state as GameReady;
    final next = state.copyWith(onboarded: true);
    emit(next);
    await _repo.save(next);
  }

  Future<void> setPlayerName(String name) async {
    if (this.state is! GameReady) return;
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    final state = this.state as GameReady;
    final next = state.copyWith(playerName: trimmed);
    emit(next);
    await _repo.save(next);
  }

  Future<void> setAvatarPath(String? path) async {
    if (this.state is! GameReady) return;
    final state = this.state as GameReady;
    final next = state.copyWith(avatarPath: path);
    emit(next);
    await _repo.save(next);
  }

  Future<void> resetProgress() async {
    final fresh = await _repo.reset();
    emit(fresh);
    if (fresh is GameReady) _onSoundEnabled?.call(fresh.soundEnabled);
  }

  Future<void> setSoundEnabled(bool val) async {
    if (this.state is! GameReady) return;
    final state = this.state as GameReady;
    final next = state.copyWith(soundEnabled: val);
    emit(next);
    _onSoundEnabled?.call(val);
    await _repo.save(next);
  }

}
