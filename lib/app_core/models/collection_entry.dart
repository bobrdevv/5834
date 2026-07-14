import 'package:freezed_annotation/freezed_annotation.dart';

part 'collection_entry.freezed.dart';
part 'collection_entry.g.dart';

@freezed
abstract class CollectionEntry with _$CollectionEntry {
  const factory CollectionEntry({
    required int count,
    required int firstFoundMs,
  }) = _CollectionEntry;

  factory CollectionEntry.fromJson(Map<String, dynamic> json) =>
      _$CollectionEntryFromJson(json);
}
