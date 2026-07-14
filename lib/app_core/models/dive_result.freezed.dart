// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dive_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DroppedItem {

 ItemModel get item; bool get isNew;
/// Create a copy of DroppedItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DroppedItemCopyWith<DroppedItem> get copyWith => _$DroppedItemCopyWithImpl<DroppedItem>(this as DroppedItem, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DroppedItem&&(identical(other.item, item) || other.item == item)&&(identical(other.isNew, isNew) || other.isNew == isNew));
}


@override
int get hashCode => Object.hash(runtimeType,item,isNew);

@override
String toString() {
  return 'DroppedItem(item: $item, isNew: $isNew)';
}


}

/// @nodoc
abstract mixin class $DroppedItemCopyWith<$Res>  {
  factory $DroppedItemCopyWith(DroppedItem value, $Res Function(DroppedItem) _then) = _$DroppedItemCopyWithImpl;
@useResult
$Res call({
 ItemModel item, bool isNew
});




}
/// @nodoc
class _$DroppedItemCopyWithImpl<$Res>
    implements $DroppedItemCopyWith<$Res> {
  _$DroppedItemCopyWithImpl(this._self, this._then);

  final DroppedItem _self;
  final $Res Function(DroppedItem) _then;

/// Create a copy of DroppedItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? item = null,Object? isNew = null,}) {
  return _then(_self.copyWith(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as ItemModel,isNew: null == isNew ? _self.isNew : isNew // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DroppedItem].
extension DroppedItemPatterns on DroppedItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DroppedItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DroppedItem() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DroppedItem value)  $default,){
final _that = this;
switch (_that) {
case _DroppedItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DroppedItem value)?  $default,){
final _that = this;
switch (_that) {
case _DroppedItem() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ItemModel item,  bool isNew)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DroppedItem() when $default != null:
return $default(_that.item,_that.isNew);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ItemModel item,  bool isNew)  $default,) {final _that = this;
switch (_that) {
case _DroppedItem():
return $default(_that.item,_that.isNew);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ItemModel item,  bool isNew)?  $default,) {final _that = this;
switch (_that) {
case _DroppedItem() when $default != null:
return $default(_that.item,_that.isNew);case _:
  return null;

}
}

}

/// @nodoc


class _DroppedItem implements DroppedItem {
  const _DroppedItem({required this.item, required this.isNew});
  

@override final  ItemModel item;
@override final  bool isNew;

/// Create a copy of DroppedItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DroppedItemCopyWith<_DroppedItem> get copyWith => __$DroppedItemCopyWithImpl<_DroppedItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DroppedItem&&(identical(other.item, item) || other.item == item)&&(identical(other.isNew, isNew) || other.isNew == isNew));
}


@override
int get hashCode => Object.hash(runtimeType,item,isNew);

@override
String toString() {
  return 'DroppedItem(item: $item, isNew: $isNew)';
}


}

/// @nodoc
abstract mixin class _$DroppedItemCopyWith<$Res> implements $DroppedItemCopyWith<$Res> {
  factory _$DroppedItemCopyWith(_DroppedItem value, $Res Function(_DroppedItem) _then) = __$DroppedItemCopyWithImpl;
@override @useResult
$Res call({
 ItemModel item, bool isNew
});




}
/// @nodoc
class __$DroppedItemCopyWithImpl<$Res>
    implements _$DroppedItemCopyWith<$Res> {
  __$DroppedItemCopyWithImpl(this._self, this._then);

  final _DroppedItem _self;
  final $Res Function(_DroppedItem) _then;

/// Create a copy of DroppedItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? item = null,Object? isNew = null,}) {
  return _then(_DroppedItem(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as ItemModel,isNew: null == isNew ? _self.isNew : isNew // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$DiveResult {

 List<DroppedItem> get items; int get pearls; int get frags; int get depth; String get zoneId; EventModel? get event; int get gems;
/// Create a copy of DiveResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiveResultCopyWith<DiveResult> get copyWith => _$DiveResultCopyWithImpl<DiveResult>(this as DiveResult, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiveResult&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.pearls, pearls) || other.pearls == pearls)&&(identical(other.frags, frags) || other.frags == frags)&&(identical(other.depth, depth) || other.depth == depth)&&(identical(other.zoneId, zoneId) || other.zoneId == zoneId)&&(identical(other.event, event) || other.event == event)&&(identical(other.gems, gems) || other.gems == gems));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),pearls,frags,depth,zoneId,event,gems);

@override
String toString() {
  return 'DiveResult(items: $items, pearls: $pearls, frags: $frags, depth: $depth, zoneId: $zoneId, event: $event, gems: $gems)';
}


}

/// @nodoc
abstract mixin class $DiveResultCopyWith<$Res>  {
  factory $DiveResultCopyWith(DiveResult value, $Res Function(DiveResult) _then) = _$DiveResultCopyWithImpl;
@useResult
$Res call({
 List<DroppedItem> items, int pearls, int frags, int depth, String zoneId, EventModel? event, int gems
});




}
/// @nodoc
class _$DiveResultCopyWithImpl<$Res>
    implements $DiveResultCopyWith<$Res> {
  _$DiveResultCopyWithImpl(this._self, this._then);

  final DiveResult _self;
  final $Res Function(DiveResult) _then;

/// Create a copy of DiveResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? pearls = null,Object? frags = null,Object? depth = null,Object? zoneId = null,Object? event = freezed,Object? gems = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<DroppedItem>,pearls: null == pearls ? _self.pearls : pearls // ignore: cast_nullable_to_non_nullable
as int,frags: null == frags ? _self.frags : frags // ignore: cast_nullable_to_non_nullable
as int,depth: null == depth ? _self.depth : depth // ignore: cast_nullable_to_non_nullable
as int,zoneId: null == zoneId ? _self.zoneId : zoneId // ignore: cast_nullable_to_non_nullable
as String,event: freezed == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as EventModel?,gems: null == gems ? _self.gems : gems // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DiveResult].
extension DiveResultPatterns on DiveResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiveResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiveResult() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiveResult value)  $default,){
final _that = this;
switch (_that) {
case _DiveResult():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiveResult value)?  $default,){
final _that = this;
switch (_that) {
case _DiveResult() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<DroppedItem> items,  int pearls,  int frags,  int depth,  String zoneId,  EventModel? event,  int gems)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiveResult() when $default != null:
return $default(_that.items,_that.pearls,_that.frags,_that.depth,_that.zoneId,_that.event,_that.gems);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<DroppedItem> items,  int pearls,  int frags,  int depth,  String zoneId,  EventModel? event,  int gems)  $default,) {final _that = this;
switch (_that) {
case _DiveResult():
return $default(_that.items,_that.pearls,_that.frags,_that.depth,_that.zoneId,_that.event,_that.gems);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<DroppedItem> items,  int pearls,  int frags,  int depth,  String zoneId,  EventModel? event,  int gems)?  $default,) {final _that = this;
switch (_that) {
case _DiveResult() when $default != null:
return $default(_that.items,_that.pearls,_that.frags,_that.depth,_that.zoneId,_that.event,_that.gems);case _:
  return null;

}
}

}

/// @nodoc


class _DiveResult implements DiveResult {
  const _DiveResult({required final  List<DroppedItem> items, required this.pearls, required this.frags, required this.depth, required this.zoneId, this.event, required this.gems}): _items = items;
  

 final  List<DroppedItem> _items;
@override List<DroppedItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int pearls;
@override final  int frags;
@override final  int depth;
@override final  String zoneId;
@override final  EventModel? event;
@override final  int gems;

/// Create a copy of DiveResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiveResultCopyWith<_DiveResult> get copyWith => __$DiveResultCopyWithImpl<_DiveResult>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiveResult&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.pearls, pearls) || other.pearls == pearls)&&(identical(other.frags, frags) || other.frags == frags)&&(identical(other.depth, depth) || other.depth == depth)&&(identical(other.zoneId, zoneId) || other.zoneId == zoneId)&&(identical(other.event, event) || other.event == event)&&(identical(other.gems, gems) || other.gems == gems));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),pearls,frags,depth,zoneId,event,gems);

@override
String toString() {
  return 'DiveResult(items: $items, pearls: $pearls, frags: $frags, depth: $depth, zoneId: $zoneId, event: $event, gems: $gems)';
}


}

/// @nodoc
abstract mixin class _$DiveResultCopyWith<$Res> implements $DiveResultCopyWith<$Res> {
  factory _$DiveResultCopyWith(_DiveResult value, $Res Function(_DiveResult) _then) = __$DiveResultCopyWithImpl;
@override @useResult
$Res call({
 List<DroppedItem> items, int pearls, int frags, int depth, String zoneId, EventModel? event, int gems
});




}
/// @nodoc
class __$DiveResultCopyWithImpl<$Res>
    implements _$DiveResultCopyWith<$Res> {
  __$DiveResultCopyWithImpl(this._self, this._then);

  final _DiveResult _self;
  final $Res Function(_DiveResult) _then;

/// Create a copy of DiveResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? pearls = null,Object? frags = null,Object? depth = null,Object? zoneId = null,Object? event = freezed,Object? gems = null,}) {
  return _then(_DiveResult(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<DroppedItem>,pearls: null == pearls ? _self.pearls : pearls // ignore: cast_nullable_to_non_nullable
as int,frags: null == frags ? _self.frags : frags // ignore: cast_nullable_to_non_nullable
as int,depth: null == depth ? _self.depth : depth // ignore: cast_nullable_to_non_nullable
as int,zoneId: null == zoneId ? _self.zoneId : zoneId // ignore: cast_nullable_to_non_nullable
as String,event: freezed == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as EventModel?,gems: null == gems ? _self.gems : gems // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
