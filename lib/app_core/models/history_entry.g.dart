// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HistoryEntry _$HistoryEntryFromJson(Map<String, dynamic> json) =>
    _HistoryEntry(
      zoneId: json['zoneId'] as String,
      depth: (json['depth'] as num).toInt(),
      pearls: (json['pearls'] as num).toInt(),
      itemCount: (json['itemCount'] as num).toInt(),
      timestampMs: (json['timestampMs'] as num).toInt(),
    );

Map<String, dynamic> _$HistoryEntryToJson(_HistoryEntry instance) =>
    <String, dynamic>{
      'zoneId': instance.zoneId,
      'depth': instance.depth,
      'pearls': instance.pearls,
      'itemCount': instance.itemCount,
      'timestampMs': instance.timestampMs,
    };
