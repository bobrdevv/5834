// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
GameState _$GameStateFromJson(
  Map<String, dynamic> json
) {
        switch (json['runtimeType']) {
                  case 'loading':
          return GameLoading.fromJson(
            json
          );
                case 'error':
          return GameError.fromJson(
            json
          );
                case 'ready':
          return GameReady.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'runtimeType',
  'GameState',
  'Invalid union type "${json['runtimeType']}"!'
);
        }
      
}

/// @nodoc
mixin _$GameState {



  /// Serializes this GameState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameState);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GameState()';
}


}

/// @nodoc
class $GameStateCopyWith<$Res>  {
$GameStateCopyWith(GameState _, $Res Function(GameState) __);
}


/// Adds pattern-matching-related methods to [GameState].
extension GameStatePatterns on GameState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GameLoading value)?  loading,TResult Function( GameError value)?  error,TResult Function( GameReady value)?  ready,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GameLoading() when loading != null:
return loading(_that);case GameError() when error != null:
return error(_that);case GameReady() when ready != null:
return ready(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GameLoading value)  loading,required TResult Function( GameError value)  error,required TResult Function( GameReady value)  ready,}){
final _that = this;
switch (_that) {
case GameLoading():
return loading(_that);case GameError():
return error(_that);case GameReady():
return ready(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GameLoading value)?  loading,TResult? Function( GameError value)?  error,TResult? Function( GameReady value)?  ready,}){
final _that = this;
switch (_that) {
case GameLoading() when loading != null:
return loading(_that);case GameError() when error != null:
return error(_that);case GameReady() when ready != null:
return ready(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( String message)?  error,TResult Function( int pearls,  int gems,  int pirateFrags,  int bermudaFrags,  bool onboarded,  bool reducedMotion,  String playerName,  String? avatarPath,  bool soundEnabled,  bool completionShown,  int divesUsed,  int divesMax,  int divesCap,  int bonusDives,  String lastReset,  String lastLogin,  bool claimedToday,  String selectedZoneId,  Map<String, int> upgrades,  Map<String, CollectionEntry> collection,  List<HistoryEntry> history)?  ready,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GameLoading() when loading != null:
return loading();case GameError() when error != null:
return error(_that.message);case GameReady() when ready != null:
return ready(_that.pearls,_that.gems,_that.pirateFrags,_that.bermudaFrags,_that.onboarded,_that.reducedMotion,_that.playerName,_that.avatarPath,_that.soundEnabled,_that.completionShown,_that.divesUsed,_that.divesMax,_that.divesCap,_that.bonusDives,_that.lastReset,_that.lastLogin,_that.claimedToday,_that.selectedZoneId,_that.upgrades,_that.collection,_that.history);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( String message)  error,required TResult Function( int pearls,  int gems,  int pirateFrags,  int bermudaFrags,  bool onboarded,  bool reducedMotion,  String playerName,  String? avatarPath,  bool soundEnabled,  bool completionShown,  int divesUsed,  int divesMax,  int divesCap,  int bonusDives,  String lastReset,  String lastLogin,  bool claimedToday,  String selectedZoneId,  Map<String, int> upgrades,  Map<String, CollectionEntry> collection,  List<HistoryEntry> history)  ready,}) {final _that = this;
switch (_that) {
case GameLoading():
return loading();case GameError():
return error(_that.message);case GameReady():
return ready(_that.pearls,_that.gems,_that.pirateFrags,_that.bermudaFrags,_that.onboarded,_that.reducedMotion,_that.playerName,_that.avatarPath,_that.soundEnabled,_that.completionShown,_that.divesUsed,_that.divesMax,_that.divesCap,_that.bonusDives,_that.lastReset,_that.lastLogin,_that.claimedToday,_that.selectedZoneId,_that.upgrades,_that.collection,_that.history);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( String message)?  error,TResult? Function( int pearls,  int gems,  int pirateFrags,  int bermudaFrags,  bool onboarded,  bool reducedMotion,  String playerName,  String? avatarPath,  bool soundEnabled,  bool completionShown,  int divesUsed,  int divesMax,  int divesCap,  int bonusDives,  String lastReset,  String lastLogin,  bool claimedToday,  String selectedZoneId,  Map<String, int> upgrades,  Map<String, CollectionEntry> collection,  List<HistoryEntry> history)?  ready,}) {final _that = this;
switch (_that) {
case GameLoading() when loading != null:
return loading();case GameError() when error != null:
return error(_that.message);case GameReady() when ready != null:
return ready(_that.pearls,_that.gems,_that.pirateFrags,_that.bermudaFrags,_that.onboarded,_that.reducedMotion,_that.playerName,_that.avatarPath,_that.soundEnabled,_that.completionShown,_that.divesUsed,_that.divesMax,_that.divesCap,_that.bonusDives,_that.lastReset,_that.lastLogin,_that.claimedToday,_that.selectedZoneId,_that.upgrades,_that.collection,_that.history);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class GameLoading implements GameState {
  const GameLoading({final  String? $type}): $type = $type ?? 'loading';
  factory GameLoading.fromJson(Map<String, dynamic> json) => _$GameLoadingFromJson(json);



@JsonKey(name: 'runtimeType')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$GameLoadingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameLoading);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GameState.loading()';
}


}




/// @nodoc
@JsonSerializable()

class GameError implements GameState {
  const GameError({required this.message, final  String? $type}): $type = $type ?? 'error';
  factory GameError.fromJson(Map<String, dynamic> json) => _$GameErrorFromJson(json);

 final  String message;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameErrorCopyWith<GameError> get copyWith => _$GameErrorCopyWithImpl<GameError>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameErrorToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameError&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'GameState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $GameErrorCopyWith<$Res> implements $GameStateCopyWith<$Res> {
  factory $GameErrorCopyWith(GameError value, $Res Function(GameError) _then) = _$GameErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$GameErrorCopyWithImpl<$Res>
    implements $GameErrorCopyWith<$Res> {
  _$GameErrorCopyWithImpl(this._self, this._then);

  final GameError _self;
  final $Res Function(GameError) _then;

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(GameError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class GameReady implements GameState {
  const GameReady({required this.pearls, required this.gems, required this.pirateFrags, required this.bermudaFrags, required this.onboarded, required this.reducedMotion, required this.playerName, this.avatarPath, required this.soundEnabled, required this.completionShown, required this.divesUsed, required this.divesMax, required this.divesCap, required this.bonusDives, required this.lastReset, required this.lastLogin, required this.claimedToday, required this.selectedZoneId, required final  Map<String, int> upgrades, required final  Map<String, CollectionEntry> collection, required final  List<HistoryEntry> history, final  String? $type}): _upgrades = upgrades,_collection = collection,_history = history,$type = $type ?? 'ready';
  factory GameReady.fromJson(Map<String, dynamic> json) => _$GameReadyFromJson(json);

 final  int pearls;
 final  int gems;
 final  int pirateFrags;
 final  int bermudaFrags;
 final  bool onboarded;
 final  bool reducedMotion;
 final  String playerName;
 final  String? avatarPath;
 final  bool soundEnabled;
 final  bool completionShown;
 final  int divesUsed;
 final  int divesMax;
 final  int divesCap;
 final  int bonusDives;
 final  String lastReset;
 final  String lastLogin;
 final  bool claimedToday;
 final  String selectedZoneId;
 final  Map<String, int> _upgrades;
 Map<String, int> get upgrades {
  if (_upgrades is EqualUnmodifiableMapView) return _upgrades;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_upgrades);
}

 final  Map<String, CollectionEntry> _collection;
 Map<String, CollectionEntry> get collection {
  if (_collection is EqualUnmodifiableMapView) return _collection;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_collection);
}

 final  List<HistoryEntry> _history;
 List<HistoryEntry> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}


@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameReadyCopyWith<GameReady> get copyWith => _$GameReadyCopyWithImpl<GameReady>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameReadyToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameReady&&(identical(other.pearls, pearls) || other.pearls == pearls)&&(identical(other.gems, gems) || other.gems == gems)&&(identical(other.pirateFrags, pirateFrags) || other.pirateFrags == pirateFrags)&&(identical(other.bermudaFrags, bermudaFrags) || other.bermudaFrags == bermudaFrags)&&(identical(other.onboarded, onboarded) || other.onboarded == onboarded)&&(identical(other.reducedMotion, reducedMotion) || other.reducedMotion == reducedMotion)&&(identical(other.playerName, playerName) || other.playerName == playerName)&&(identical(other.avatarPath, avatarPath) || other.avatarPath == avatarPath)&&(identical(other.soundEnabled, soundEnabled) || other.soundEnabled == soundEnabled)&&(identical(other.completionShown, completionShown) || other.completionShown == completionShown)&&(identical(other.divesUsed, divesUsed) || other.divesUsed == divesUsed)&&(identical(other.divesMax, divesMax) || other.divesMax == divesMax)&&(identical(other.divesCap, divesCap) || other.divesCap == divesCap)&&(identical(other.bonusDives, bonusDives) || other.bonusDives == bonusDives)&&(identical(other.lastReset, lastReset) || other.lastReset == lastReset)&&(identical(other.lastLogin, lastLogin) || other.lastLogin == lastLogin)&&(identical(other.claimedToday, claimedToday) || other.claimedToday == claimedToday)&&(identical(other.selectedZoneId, selectedZoneId) || other.selectedZoneId == selectedZoneId)&&const DeepCollectionEquality().equals(other._upgrades, _upgrades)&&const DeepCollectionEquality().equals(other._collection, _collection)&&const DeepCollectionEquality().equals(other._history, _history));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,pearls,gems,pirateFrags,bermudaFrags,onboarded,reducedMotion,playerName,avatarPath,soundEnabled,completionShown,divesUsed,divesMax,divesCap,bonusDives,lastReset,lastLogin,claimedToday,selectedZoneId,const DeepCollectionEquality().hash(_upgrades),const DeepCollectionEquality().hash(_collection),const DeepCollectionEquality().hash(_history)]);

@override
String toString() {
  return 'GameState.ready(pearls: $pearls, gems: $gems, pirateFrags: $pirateFrags, bermudaFrags: $bermudaFrags, onboarded: $onboarded, reducedMotion: $reducedMotion, playerName: $playerName, avatarPath: $avatarPath, soundEnabled: $soundEnabled, completionShown: $completionShown, divesUsed: $divesUsed, divesMax: $divesMax, divesCap: $divesCap, bonusDives: $bonusDives, lastReset: $lastReset, lastLogin: $lastLogin, claimedToday: $claimedToday, selectedZoneId: $selectedZoneId, upgrades: $upgrades, collection: $collection, history: $history)';
}


}

/// @nodoc
abstract mixin class $GameReadyCopyWith<$Res> implements $GameStateCopyWith<$Res> {
  factory $GameReadyCopyWith(GameReady value, $Res Function(GameReady) _then) = _$GameReadyCopyWithImpl;
@useResult
$Res call({
 int pearls, int gems, int pirateFrags, int bermudaFrags, bool onboarded, bool reducedMotion, String playerName, String? avatarPath, bool soundEnabled, bool completionShown, int divesUsed, int divesMax, int divesCap, int bonusDives, String lastReset, String lastLogin, bool claimedToday, String selectedZoneId, Map<String, int> upgrades, Map<String, CollectionEntry> collection, List<HistoryEntry> history
});




}
/// @nodoc
class _$GameReadyCopyWithImpl<$Res>
    implements $GameReadyCopyWith<$Res> {
  _$GameReadyCopyWithImpl(this._self, this._then);

  final GameReady _self;
  final $Res Function(GameReady) _then;

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pearls = null,Object? gems = null,Object? pirateFrags = null,Object? bermudaFrags = null,Object? onboarded = null,Object? reducedMotion = null,Object? playerName = null,Object? avatarPath = freezed,Object? soundEnabled = null,Object? completionShown = null,Object? divesUsed = null,Object? divesMax = null,Object? divesCap = null,Object? bonusDives = null,Object? lastReset = null,Object? lastLogin = null,Object? claimedToday = null,Object? selectedZoneId = null,Object? upgrades = null,Object? collection = null,Object? history = null,}) {
  return _then(GameReady(
pearls: null == pearls ? _self.pearls : pearls // ignore: cast_nullable_to_non_nullable
as int,gems: null == gems ? _self.gems : gems // ignore: cast_nullable_to_non_nullable
as int,pirateFrags: null == pirateFrags ? _self.pirateFrags : pirateFrags // ignore: cast_nullable_to_non_nullable
as int,bermudaFrags: null == bermudaFrags ? _self.bermudaFrags : bermudaFrags // ignore: cast_nullable_to_non_nullable
as int,onboarded: null == onboarded ? _self.onboarded : onboarded // ignore: cast_nullable_to_non_nullable
as bool,reducedMotion: null == reducedMotion ? _self.reducedMotion : reducedMotion // ignore: cast_nullable_to_non_nullable
as bool,playerName: null == playerName ? _self.playerName : playerName // ignore: cast_nullable_to_non_nullable
as String,avatarPath: freezed == avatarPath ? _self.avatarPath : avatarPath // ignore: cast_nullable_to_non_nullable
as String?,soundEnabled: null == soundEnabled ? _self.soundEnabled : soundEnabled // ignore: cast_nullable_to_non_nullable
as bool,completionShown: null == completionShown ? _self.completionShown : completionShown // ignore: cast_nullable_to_non_nullable
as bool,divesUsed: null == divesUsed ? _self.divesUsed : divesUsed // ignore: cast_nullable_to_non_nullable
as int,divesMax: null == divesMax ? _self.divesMax : divesMax // ignore: cast_nullable_to_non_nullable
as int,divesCap: null == divesCap ? _self.divesCap : divesCap // ignore: cast_nullable_to_non_nullable
as int,bonusDives: null == bonusDives ? _self.bonusDives : bonusDives // ignore: cast_nullable_to_non_nullable
as int,lastReset: null == lastReset ? _self.lastReset : lastReset // ignore: cast_nullable_to_non_nullable
as String,lastLogin: null == lastLogin ? _self.lastLogin : lastLogin // ignore: cast_nullable_to_non_nullable
as String,claimedToday: null == claimedToday ? _self.claimedToday : claimedToday // ignore: cast_nullable_to_non_nullable
as bool,selectedZoneId: null == selectedZoneId ? _self.selectedZoneId : selectedZoneId // ignore: cast_nullable_to_non_nullable
as String,upgrades: null == upgrades ? _self._upgrades : upgrades // ignore: cast_nullable_to_non_nullable
as Map<String, int>,collection: null == collection ? _self._collection : collection // ignore: cast_nullable_to_non_nullable
as Map<String, CollectionEntry>,history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<HistoryEntry>,
  ));
}


}

// dart format on
