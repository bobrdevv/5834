import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../app_core/models/dive_result.dart';
import '../../../data/catalog.dart';

part 'dive_state.freezed.dart';

@freezed
sealed class DiveState with _$DiveState {
  const DiveState._();
  const factory DiveState.idle() = DiveIdle;
  const factory DiveState.descent({
    required int targetDepth,
    required double progress,
    required DiveResult result,
  }) = DiveDescent;
  const factory DiveState.event({
    required EventModel event,
    required DiveResult result,
  }) = DiveEvent;
  const factory DiveState.reveal({
    required DiveResult result,
    required bool collected,
  }) = DiveReveal;
}
