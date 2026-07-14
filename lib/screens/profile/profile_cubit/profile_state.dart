import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_state.freezed.dart';

@freezed
sealed class ProfileState with _$ProfileState {
  const factory ProfileState.idle() = ProfileIdle;
  const factory ProfileState.picking() = ProfilePicking;
  const factory ProfileState.permissionDenied() = ProfilePermissionDenied;
}
