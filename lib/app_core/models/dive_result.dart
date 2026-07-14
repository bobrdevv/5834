import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/catalog.dart';

part 'dive_result.freezed.dart';

@freezed
abstract class DroppedItem with _$DroppedItem {
  const factory DroppedItem({
    required ItemModel item,
    required bool isNew,
  }) = _DroppedItem;
}

@freezed
abstract class DiveResult with _$DiveResult {
  const factory DiveResult({
    required List<DroppedItem> items,
    required int pearls,
    required int frags,
    required int depth,
    required String zoneId,
    EventModel? event,
    required int gems,
  }) = _DiveResult;
}
