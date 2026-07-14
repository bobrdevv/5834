import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import '../app_core/app_constants/app_texts.dart';
import '../app_core/models/collection_entry.dart';
import '../app_core/models/game_state.dart';
import '../app_core/models/history_entry.dart';
import '../data/rng.dart';
import 'save_repository.dart';

const _boxName = 'deeploot';
const _saveKey = 'save_v1';
const _schemaVersion = 1;

class SaveRepositoryImpl implements SaveRepository {
  @override
  Future<GameState> load() async {
    final box = await Hive.openBox<dynamic>(_boxName);
    final raw = box.get(_saveKey);
    if (raw == null) return _seedState();
    try {
      return _fromMap(Map<String, dynamic>.from(raw as Map));
    } catch (_) {
      return _seedState();
    }
  }

  @override
  Future<void> save(GameState state) async {
    if (state is! GameReady) return;
    final box = await Hive.openBox<dynamic>(_boxName);
    await box.put(_saveKey, _toMap(state));
  }

  @override
  Future<void> clear() async {
    final box = await Hive.openBox<dynamic>(_boxName);
    await box.delete(_saveKey);
  }

  @override
  Future<GameState> reset() async {
    await clear();
    final fresh = _seedState();
    await save(fresh);
    return fresh;
  }

  Map<String, dynamic> _toMap(GameReady s) => {
    'schemaVersion': _schemaVersion,
    'pearls': s.pearls,
    'gems': s.gems,
    'pirateFrags': s.pirateFrags,
    'bermudaFrags': s.bermudaFrags,
    'onboarded': s.onboarded,
    'reducedMotion': s.reducedMotion,
    'playerName': s.playerName,
    'avatarPath': s.avatarPath,
    'soundEnabled': s.soundEnabled,
    'completionShown': s.completionShown,
    'divesUsed': s.divesUsed,
    'divesMax': s.divesMax,
    'divesCap': s.divesCap,
    'bonusDives': s.bonusDives,
    'lastReset': s.lastReset,
    'lastLogin': s.lastLogin,
    'claimedToday': s.claimedToday,
    'selectedZoneId': s.selectedZoneId,
    'upgrades': s.upgrades,
    'collection': s.collection.map((k, v) => MapEntry(k, {'count': v.count, 'firstFoundMs': v.firstFoundMs})),
    'history': s.history.map((h) => {'zoneId': h.zoneId, 'depth': h.depth, 'pearls': h.pearls, 'itemCount': h.itemCount, 'timestampMs': h.timestampMs}).toList(),
  };

  GameReady _fromMap(Map<String, dynamic> m) => GameReady(
    pearls: m['pearls'] as int,
    gems: m['gems'] as int,
    pirateFrags: (m['pirateFrags'] as int?) ?? 0,
    bermudaFrags: (m['bermudaFrags'] as int?) ?? 0,
    onboarded: m['onboarded'] as bool,
    reducedMotion: (m['reducedMotion'] as bool?) ?? false,
    playerName: (m['playerName'] as String?) ?? AppTexts.defaultPlayerName,
    avatarPath: m['avatarPath'] as String?,
    soundEnabled: (m['soundEnabled'] as bool?) ?? true,
    completionShown: (m['completionShown'] as bool?) ?? false,
    divesUsed: m['divesUsed'] as int,
    divesMax: m['divesMax'] as int,
    divesCap: m['divesCap'] as int,
    bonusDives: m['bonusDives'] as int,
    lastReset: m['lastReset'] as String,
    lastLogin: m['lastLogin'] as String,
    claimedToday: m['claimedToday'] as bool,
    selectedZoneId: m['selectedZoneId'] as String,
    upgrades: Map<String, int>.from(m['upgrades'] as Map),
    collection: (m['collection'] as Map).map((k, v) {
      final vm = Map<String, dynamic>.from(v as Map);
      return MapEntry(k as String, CollectionEntry(count: vm['count'] as int, firstFoundMs: vm['firstFoundMs'] as int));
    }),
    history: (m['history'] as List).map((e) {
      final em = Map<String, dynamic>.from(e as Map);
      return HistoryEntry(zoneId: em['zoneId'] as String, depth: em['depth'] as int, pearls: em['pearls'] as int, itemCount: em['itemCount'] as int, timestampMs: em['timestampMs'] as int);
    }).toList(),
  );

  GameReady _seedState() => GameReady(
    pearls: 0,
    gems: 0,
    pirateFrags: 0,
    bermudaFrags: 0,
    onboarded: false,
    reducedMotion: false,
    playerName: AppTexts.defaultPlayerName,
    avatarPath: null,
    soundEnabled: true,
    completionShown: false,
    divesUsed: 0,
    divesMax: 3,
    divesCap: 5,
    bonusDives: 0,
    lastReset: todayKey(),
    lastLogin: todayKey(),
    claimedToday: false,
    selectedZoneId: 'reef',
    upgrades: const {'hull': 1, 'sonar': 1, 'oxygen': 1, 'scanner': 1, 'cargo': 1},
    collection: const {},
    history: const [],
  );
}
