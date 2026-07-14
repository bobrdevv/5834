// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'loading_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LoadingState {



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingState);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoadingState()';
}


}

/// @nodoc
class $LoadingStateCopyWith<$Res>  {
$LoadingStateCopyWith(LoadingState _, $Res Function(LoadingState) __);
}


/// Adds pattern-matching-related methods to [LoadingState].
extension LoadingStatePatterns on LoadingState {
/// A variant of `map` that fallback to returning `orElse`.
@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadingInProgress value)?  loading,TResult Function( LoadingDone value)?  done,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadingInProgress() when loading != null:
return loading(_that);case LoadingDone() when done != null:
return done(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadingInProgress value)  loading,required TResult Function( LoadingDone value)  done,}){
final _that = this;
switch (_that) {
case LoadingInProgress():
return loading(_that);case LoadingDone():
return done(_that);}
}
/// A variant of `map` that fallback to returning `null`.
@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadingInProgress value)?  loading,TResult? Function( LoadingDone value)?  done,}){
final _that = this;
switch (_that) {
case LoadingInProgress() when loading != null:
return loading(_that);case LoadingDone() when done != null:
return done(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( double progress,  String stageLabel)?  loading,TResult Function()?  done,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadingInProgress() when loading != null:
return loading(_that.progress,_that.stageLabel);case LoadingDone() when done != null:
return done();case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( double progress,  String stageLabel)  loading,required TResult Function()  done,}) {final _that = this;
switch (_that) {
case LoadingInProgress():
return loading(_that.progress,_that.stageLabel);case LoadingDone():
return done();}
}
/// A variant of `when` that fallback to returning `null`
@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( double progress,  String stageLabel)?  loading,TResult? Function()?  done,}) {final _that = this;
switch (_that) {
case LoadingInProgress() when loading != null:
return loading(_that.progress,_that.stageLabel);case LoadingDone() when done != null:
return done();case _:
  return null;

}
}

}

/// @nodoc
abstract mixin class $LoadingInProgressCopyWith<$Res> implements $LoadingStateCopyWith<$Res> {
  factory $LoadingInProgressCopyWith(LoadingInProgress value, $Res Function(LoadingInProgress) _then) = _$LoadingInProgressCopyWithImpl;
@useResult
$Res call({
 double progress, String stageLabel
});




}
/// @nodoc
class _$LoadingInProgressCopyWithImpl<$Res>
    implements $LoadingInProgressCopyWith<$Res> {
  _$LoadingInProgressCopyWithImpl(this._self, this._then);

  final LoadingInProgress _self;
  final $Res Function(LoadingInProgress) _then;

/// Create a copy of LoadingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? progress = null,Object? stageLabel = null,}) {
  return _then(LoadingInProgress(
progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,stageLabel: null == stageLabel ? _self.stageLabel : stageLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc


class LoadingInProgress implements LoadingState {
  const LoadingInProgress({required this.progress, required this.stageLabel});


 final  double progress;
 final  String stageLabel;

/// Create a copy of LoadingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadingInProgressCopyWith<LoadingInProgress> get copyWith => _$LoadingInProgressCopyWithImpl<LoadingInProgress>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingInProgress&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.stageLabel, stageLabel) || other.stageLabel == stageLabel));
}


@override
int get hashCode => Object.hash(runtimeType,progress,stageLabel);

@override
String toString() {
  return 'LoadingState.loading(progress: $progress, stageLabel: $stageLabel)';
}


}

/// @nodoc


class LoadingDone implements LoadingState {
  const LoadingDone();



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingDone);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoadingState.done()';
}


}

// dart format on
