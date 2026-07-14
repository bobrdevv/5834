// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'webview_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WebviewState {

 double get progress;

@JsonKey(includeFromJson: false, includeToJson: false)
$WebviewStateCopyWith<WebviewState> get copyWith;
}

/// @nodoc
abstract mixin class $WebviewStateCopyWith<$Res>  {
  factory $WebviewStateCopyWith(WebviewState value, $Res Function(WebviewState) _then) = _$WebviewStateCopyWithImpl;
@useResult
$Res call({
 double progress
});




}
/// @nodoc
class _$WebviewStateCopyWithImpl<$Res>
    implements $WebviewStateCopyWith<$Res> {
  _$WebviewStateCopyWithImpl(this._self, this._then);

  final WebviewState _self;
  final $Res Function(WebviewState) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? progress = null,}) {
  return _then(_WebviewState(
progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc


class _WebviewState implements WebviewState {
  const _WebviewState({required this.progress});

 @override final  double progress;

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WebviewState&&(identical(other.progress, progress) || other.progress == progress));
}


@override
int get hashCode => Object.hash(runtimeType,progress);

@override
String toString() {
  return 'WebviewState(progress: $progress)';
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
@pragma('vm:prefer-inline')
$WebviewStateCopyWith<_WebviewState> get copyWith => _$WebviewStateCopyWithImpl<_WebviewState>(this, (v) => v as _WebviewState);

}

// dart format on
