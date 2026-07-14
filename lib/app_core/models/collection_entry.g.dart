// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collection_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CollectionEntry _$CollectionEntryFromJson(Map<String, dynamic> json) =>
    _CollectionEntry(
      count: (json['count'] as num).toInt(),
      firstFoundMs: (json['firstFoundMs'] as num).toInt(),
    );

Map<String, dynamic> _$CollectionEntryToJson(_CollectionEntry instance) =>
    <String, dynamic>{
      'count': instance.count,
      'firstFoundMs': instance.firstFoundMs,
    };
