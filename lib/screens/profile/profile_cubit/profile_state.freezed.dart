// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileState {

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType && other is ProfileState);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileState()';
}

}

/// @nodoc
class $ProfileStateCopyWith<$Res> {
$ProfileStateCopyWith(ProfileState _, $Res Function(ProfileState) __);
}

/// @nodoc

class ProfileIdle implements ProfileState {
  const ProfileIdle();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType && other is ProfileIdle);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileState.idle()';
}

}

/// @nodoc

class ProfilePicking implements ProfileState {
  const ProfilePicking();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType && other is ProfilePicking);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileState.picking()';
}

}

/// @nodoc

class ProfilePermissionDenied implements ProfileState {
  const ProfilePermissionDenied();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType && other is ProfilePermissionDenied);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileState.permissionDenied()';
}

}

// dart format on
