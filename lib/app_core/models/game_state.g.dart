// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GameLoading _$GameLoadingFromJson(Map<String, dynamic> json) =>
    GameLoading($type: json['runtimeType'] as String?);

Map<String, dynamic> _$GameLoadingToJson(GameLoading instance) =>
    <String, dynamic>{'runtimeType': instance.$type};

GameError _$GameErrorFromJson(Map<String, dynamic> json) => GameError(
  message: json['message'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$GameErrorToJson(GameError instance) => <String, dynamic>{
  'message': instance.message,
  'runtimeType': instance.$type,
};

GameReady _$GameReadyFromJson(Map<String, dynamic> json) => GameReady(
  pearls: (json['pearls'] as num).toInt(),
  gems: (json['gems'] as num).toInt(),
  pirateFrags: (json['pirateFrags'] as num? ?? 0).toInt(),
  bermudaFrags: (json['bermudaFrags'] as num? ?? 0).toInt(),
  onboarded: json['onboarded'] as bool,
  reducedMotion: json['reducedMotion'] as bool,
  playerName: json['playerName'] as String? ?? 'Diver',
  avatarPath: json['avatarPath'] as String?,
  soundEnabled: json['soundEnabled'] as bool? ?? true,
  completionShown: json['completionShown'] as bool? ?? false,
  divesUsed: (json['divesUsed'] as num).toInt(),
  divesMax: (json['divesMax'] as num).toInt(),
  divesCap: (json['divesCap'] as num).toInt(),
  bonusDives: (json['bonusDives'] as num).toInt(),
  lastReset: json['lastReset'] as String,
  lastLogin: json['lastLogin'] as String,
  claimedToday: json['claimedToday'] as bool,
  selectedZoneId: json['selectedZoneId'] as String,
  upgrades: Map<String, int>.from(json['upgrades'] as Map),
  collection: (json['collection'] as Map<String, dynamic>).map(
    (k, e) => MapEntry(k, CollectionEntry.fromJson(e as Map<String, dynamic>)),
  ),
  history: (json['history'] as List<dynamic>)
      .map((e) => HistoryEntry.fromJson(e as Map<String, dynamic>))
      .toList(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$GameReadyToJson(GameReady instance) => <String, dynamic>{
  'pearls': instance.pearls,
  'gems': instance.gems,
  'pirateFrags': instance.pirateFrags,
  'bermudaFrags': instance.bermudaFrags,
  'onboarded': instance.onboarded,
  'reducedMotion': instance.reducedMotion,
  'playerName': instance.playerName,
  'avatarPath': instance.avatarPath,
  'soundEnabled': instance.soundEnabled,
  'completionShown': instance.completionShown,
  'divesUsed': instance.divesUsed,
  'divesMax': instance.divesMax,
  'divesCap': instance.divesCap,
  'bonusDives': instance.bonusDives,
  'lastReset': instance.lastReset,
  'lastLogin': instance.lastLogin,
  'claimedToday': instance.claimedToday,
  'selectedZoneId': instance.selectedZoneId,
  'upgrades': instance.upgrades,
  'collection': instance.collection,
  'history': instance.history,
  'runtimeType': instance.$type,
};
