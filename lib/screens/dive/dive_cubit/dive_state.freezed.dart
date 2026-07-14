// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

part of 'dive_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

Error _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$DiveState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(int targetDepth, double progress, DiveResult result) descent,
    required TResult Function(EventModel event, DiveResult result) event,
    required TResult Function(DiveResult result, bool collected) reveal,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(int targetDepth, double progress, DiveResult result)? descent,
    TResult? Function(EventModel event, DiveResult result)? event,
    TResult? Function(DiveResult result, bool collected)? reveal,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(int targetDepth, double progress, DiveResult result)? descent,
    TResult Function(EventModel event, DiveResult result)? event,
    TResult Function(DiveResult result, bool collected)? reveal,
    required TResult Function() orElse,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DiveIdle value) idle,
    required TResult Function(DiveDescent value) descent,
    required TResult Function(DiveEvent value) event,
    required TResult Function(DiveReveal value) reveal,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DiveIdle value)? idle,
    TResult? Function(DiveDescent value)? descent,
    TResult? Function(DiveEvent value)? event,
    TResult? Function(DiveReveal value)? reveal,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DiveIdle value)? idle,
    TResult Function(DiveDescent value)? descent,
    TResult Function(DiveEvent value)? event,
    TResult Function(DiveReveal value)? reveal,
    required TResult Function(DiveState value) orElse,
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DiveStateCopyWith<$Res> {}

/// @nodoc
class _$DiveStateCopyWithImpl<$Res, $Val extends DiveState>
    implements $DiveStateCopyWith<$Res> {
  _$DiveStateCopyWithImpl(this._value, this._then);
  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$DiveIdleImplCopyWith<$Res> {}

/// @nodoc
class __$$DiveIdleImplCopyWithImpl<$Res>
    extends _$DiveStateCopyWithImpl<$Res, _$DiveIdleImpl>
    implements _$$DiveIdleImplCopyWith<$Res> {
  __$$DiveIdleImplCopyWithImpl(
      _$DiveIdleImpl _value, $Res Function(_$DiveIdleImpl) _then)
      : super(_value, _then);
}

/// @nodoc
class _$DiveIdleImpl extends DiveIdle {
  const _$DiveIdleImpl() : super._();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$DiveIdleImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(int targetDepth, double progress, DiveResult result) descent,
    required TResult Function(EventModel event, DiveResult result) event,
    required TResult Function(DiveResult result, bool collected) reveal,
  }) =>
      idle();

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(int targetDepth, double progress, DiveResult result)? descent,
    TResult? Function(EventModel event, DiveResult result)? event,
    TResult? Function(DiveResult result, bool collected)? reveal,
  }) =>
      idle?.call();

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(int targetDepth, double progress, DiveResult result)? descent,
    TResult Function(EventModel event, DiveResult result)? event,
    TResult Function(DiveResult result, bool collected)? reveal,
    required TResult Function() orElse,
  }) =>
      idle != null ? idle() : orElse();

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DiveIdle value) idle,
    required TResult Function(DiveDescent value) descent,
    required TResult Function(DiveEvent value) event,
    required TResult Function(DiveReveal value) reveal,
  }) =>
      idle(this);

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DiveIdle value)? idle,
    TResult? Function(DiveDescent value)? descent,
    TResult? Function(DiveEvent value)? event,
    TResult? Function(DiveReveal value)? reveal,
  }) =>
      idle?.call(this);

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DiveIdle value)? idle,
    TResult Function(DiveDescent value)? descent,
    TResult Function(DiveEvent value)? event,
    TResult Function(DiveReveal value)? reveal,
    required TResult Function(DiveState value) orElse,
  }) =>
      idle != null ? idle(this) : orElse(this);
}

abstract class DiveIdle extends DiveState {
  const factory DiveIdle() = _$DiveIdleImpl;
  const DiveIdle._() : super._();
}

/// @nodoc
abstract class _$$DiveDescentImplCopyWith<$Res> {
  factory _$$DiveDescentImplCopyWith(
          _$DiveDescentImpl value, $Res Function(_$DiveDescentImpl) then) =
      __$$DiveDescentImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int targetDepth, double progress, DiveResult result});
}

/// @nodoc
class __$$DiveDescentImplCopyWithImpl<$Res>
    extends _$DiveStateCopyWithImpl<$Res, _$DiveDescentImpl>
    implements _$$DiveDescentImplCopyWith<$Res> {
  __$$DiveDescentImplCopyWithImpl(
      _$DiveDescentImpl _value, $Res Function(_$DiveDescentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? targetDepth = null,
    Object? progress = null,
    Object? result = null,
  }) {
    return _then(_$DiveDescentImpl(
      targetDepth:
          null == targetDepth ? _value.targetDepth : targetDepth as int,
      progress: null == progress ? _value.progress : progress as double,
      result: null == result ? _value.result : result as DiveResult,
    ));
  }
}

/// @nodoc
class _$DiveDescentImpl extends DiveDescent {
  const _$DiveDescentImpl(
      {required this.targetDepth,
      required this.progress,
      required this.result})
      : super._();

  @override
  final int targetDepth;
  @override
  final double progress;
  @override
  final DiveResult result;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DiveDescentImpl &&
            (identical(other.targetDepth, targetDepth) ||
                other.targetDepth == targetDepth) &&
            (identical(other.progress, progress) ||
                other.progress == progress) &&
            (identical(other.result, result) || other.result == result));
  }

  @override
  int get hashCode => Object.hash(runtimeType, targetDepth, progress, result);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(int targetDepth, double progress, DiveResult result) descent,
    required TResult Function(EventModel event, DiveResult result) event,
    required TResult Function(DiveResult result, bool collected) reveal,
  }) =>
      descent(targetDepth, progress, result);

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(int targetDepth, double progress, DiveResult result)? descent,
    TResult? Function(EventModel event, DiveResult result)? event,
    TResult? Function(DiveResult result, bool collected)? reveal,
  }) =>
      descent?.call(targetDepth, progress, result);

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(int targetDepth, double progress, DiveResult result)? descent,
    TResult Function(EventModel event, DiveResult result)? event,
    TResult Function(DiveResult result, bool collected)? reveal,
    required TResult Function() orElse,
  }) =>
      descent != null ? descent(targetDepth, progress, result) : orElse();

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DiveIdle value) idle,
    required TResult Function(DiveDescent value) descent,
    required TResult Function(DiveEvent value) event,
    required TResult Function(DiveReveal value) reveal,
  }) =>
      descent(this);

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DiveIdle value)? idle,
    TResult? Function(DiveDescent value)? descent,
    TResult? Function(DiveEvent value)? event,
    TResult? Function(DiveReveal value)? reveal,
  }) =>
      descent?.call(this);

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DiveIdle value)? idle,
    TResult Function(DiveDescent value)? descent,
    TResult Function(DiveEvent value)? event,
    TResult Function(DiveReveal value)? reveal,
    required TResult Function(DiveState value) orElse,
  }) =>
      descent != null ? descent(this) : orElse(this);
}

abstract class DiveDescent extends DiveState {
  const factory DiveDescent(
      {required int targetDepth,
      required double progress,
      required DiveResult result}) = _$DiveDescentImpl;
  const DiveDescent._() : super._();
  int get targetDepth;
  double get progress;
  DiveResult get result;
}

/// @nodoc
abstract class _$$DiveEventImplCopyWith<$Res> {
  factory _$$DiveEventImplCopyWith(
          _$DiveEventImpl value, $Res Function(_$DiveEventImpl) then) =
      __$$DiveEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({EventModel event, DiveResult result});
}

/// @nodoc
class __$$DiveEventImplCopyWithImpl<$Res>
    extends _$DiveStateCopyWithImpl<$Res, _$DiveEventImpl>
    implements _$$DiveEventImplCopyWith<$Res> {
  __$$DiveEventImplCopyWithImpl(
      _$DiveEventImpl _value, $Res Function(_$DiveEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? event = null,
    Object? result = null,
  }) {
    return _then(_$DiveEventImpl(
      event: null == event ? _value.event : event as EventModel,
      result: null == result ? _value.result : result as DiveResult,
    ));
  }
}

/// @nodoc
class _$DiveEventImpl extends DiveEvent {
  const _$DiveEventImpl({required this.event, required this.result})
      : super._();

  @override
  final EventModel event;
  @override
  final DiveResult result;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DiveEventImpl &&
            (identical(other.event, event) || other.event == event) &&
            (identical(other.result, result) || other.result == result));
  }

  @override
  int get hashCode => Object.hash(runtimeType, event, result);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(int targetDepth, double progress, DiveResult result) descent,
    required TResult Function(EventModel event, DiveResult result) event,
    required TResult Function(DiveResult result, bool collected) reveal,
  }) =>
      event(this.event, result);

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(int targetDepth, double progress, DiveResult result)? descent,
    TResult? Function(EventModel event, DiveResult result)? event,
    TResult? Function(DiveResult result, bool collected)? reveal,
  }) =>
      event?.call(this.event, result);

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(int targetDepth, double progress, DiveResult result)? descent,
    TResult Function(EventModel event, DiveResult result)? event,
    TResult Function(DiveResult result, bool collected)? reveal,
    required TResult Function() orElse,
  }) =>
      event != null ? event(this.event, result) : orElse();

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DiveIdle value) idle,
    required TResult Function(DiveDescent value) descent,
    required TResult Function(DiveEvent value) event,
    required TResult Function(DiveReveal value) reveal,
  }) =>
      event(this);

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DiveIdle value)? idle,
    TResult? Function(DiveDescent value)? descent,
    TResult? Function(DiveEvent value)? event,
    TResult? Function(DiveReveal value)? reveal,
  }) =>
      event?.call(this);

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DiveIdle value)? idle,
    TResult Function(DiveDescent value)? descent,
    TResult Function(DiveEvent value)? event,
    TResult Function(DiveReveal value)? reveal,
    required TResult Function(DiveState value) orElse,
  }) =>
      event != null ? event(this) : orElse(this);
}

abstract class DiveEvent extends DiveState {
  const factory DiveEvent(
      {required EventModel event,
      required DiveResult result}) = _$DiveEventImpl;
  const DiveEvent._() : super._();
  EventModel get event;
  DiveResult get result;
}

/// @nodoc
abstract class _$$DiveRevealImplCopyWith<$Res> {
  factory _$$DiveRevealImplCopyWith(
          _$DiveRevealImpl value, $Res Function(_$DiveRevealImpl) then) =
      __$$DiveRevealImplCopyWithImpl<$Res>;
  @useResult
  $Res call({DiveResult result, bool collected});
}

/// @nodoc
class __$$DiveRevealImplCopyWithImpl<$Res>
    extends _$DiveStateCopyWithImpl<$Res, _$DiveRevealImpl>
    implements _$$DiveRevealImplCopyWith<$Res> {
  __$$DiveRevealImplCopyWithImpl(
      _$DiveRevealImpl _value, $Res Function(_$DiveRevealImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? result = null,
    Object? collected = null,
  }) {
    return _then(_$DiveRevealImpl(
      result: null == result ? _value.result : result as DiveResult,
      collected: null == collected ? _value.collected : collected as bool,
    ));
  }
}

/// @nodoc
class _$DiveRevealImpl extends DiveReveal {
  const _$DiveRevealImpl({required this.result, required this.collected})
      : super._();

  @override
  final DiveResult result;
  @override
  final bool collected;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DiveRevealImpl &&
            (identical(other.result, result) || other.result == result) &&
            (identical(other.collected, collected) ||
                other.collected == collected));
  }

  @override
  int get hashCode => Object.hash(runtimeType, result, collected);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function(int targetDepth, double progress, DiveResult result) descent,
    required TResult Function(EventModel event, DiveResult result) event,
    required TResult Function(DiveResult result, bool collected) reveal,
  }) =>
      reveal(result, collected);

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function(int targetDepth, double progress, DiveResult result)? descent,
    TResult? Function(EventModel event, DiveResult result)? event,
    TResult? Function(DiveResult result, bool collected)? reveal,
  }) =>
      reveal?.call(result, collected);

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function(int targetDepth, double progress, DiveResult result)? descent,
    TResult Function(EventModel event, DiveResult result)? event,
    TResult Function(DiveResult result, bool collected)? reveal,
    required TResult Function() orElse,
  }) =>
      reveal != null ? reveal(result, collected) : orElse();

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(DiveIdle value) idle,
    required TResult Function(DiveDescent value) descent,
    required TResult Function(DiveEvent value) event,
    required TResult Function(DiveReveal value) reveal,
  }) =>
      reveal(this);

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DiveIdle value)? idle,
    TResult? Function(DiveDescent value)? descent,
    TResult? Function(DiveEvent value)? event,
    TResult? Function(DiveReveal value)? reveal,
  }) =>
      reveal?.call(this);

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DiveIdle value)? idle,
    TResult Function(DiveDescent value)? descent,
    TResult Function(DiveEvent value)? event,
    TResult Function(DiveReveal value)? reveal,
    required TResult Function(DiveState value) orElse,
  }) =>
      reveal != null ? reveal(this) : orElse(this);
}

abstract class DiveReveal extends DiveState {
  const factory DiveReveal(
      {required DiveResult result,
      required bool collected}) = _$DiveRevealImpl;
  const DiveReveal._() : super._();
  DiveResult get result;
  bool get collected;
}
