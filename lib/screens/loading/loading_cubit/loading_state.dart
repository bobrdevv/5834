import 'package:freezed_annotation/freezed_annotation.dart';
part 'loading_state.freezed.dart';

@freezed
sealed class LoadingState with _$LoadingState {
  const factory LoadingState.loading({
    required double progress,
    required String stageLabel,
  }) = LoadingInProgress;
  const factory LoadingState.done() = LoadingDone;
}
