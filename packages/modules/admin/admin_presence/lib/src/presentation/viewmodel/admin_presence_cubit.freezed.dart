// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_presence_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminPresenceState {

 AdminPresenceWindow get window;
/// Create a copy of AdminPresenceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminPresenceStateCopyWith<AdminPresenceState> get copyWith => _$AdminPresenceStateCopyWithImpl<AdminPresenceState>(this as AdminPresenceState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminPresenceState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminPresenceState&&(identical(other.window, _this.window) || other.window == _this.window));
}


@override
int get hashCode {
  final _this = this as AdminPresenceState;
  return Object.hash(runtimeType,_this.window);
}

@override
String toString() {
  final _this = this as AdminPresenceState;
  return 'AdminPresenceState(window: ${_this.window})';
}


}

/// @nodoc
abstract mixin class $AdminPresenceStateCopyWith<$Res>  {
  factory $AdminPresenceStateCopyWith(AdminPresenceState value, $Res Function(AdminPresenceState) _then) = _$AdminPresenceStateCopyWithImpl;
@useResult
$Res call({
 AdminPresenceWindow window
});




}
/// @nodoc
class _$AdminPresenceStateCopyWithImpl<$Res>
    implements $AdminPresenceStateCopyWith<$Res> {
  _$AdminPresenceStateCopyWithImpl(this._self, this._then);

  final AdminPresenceState _self;
  final $Res Function(AdminPresenceState) _then;

/// Create a copy of AdminPresenceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? window = null,}) {
  return _then(_self.copyWith(
window: null == window ? _self.window : window // ignore: cast_nullable_to_non_nullable
as AdminPresenceWindow,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminPresenceState].
extension AdminPresenceStatePatterns on AdminPresenceState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AdminPresenceLoadingState value)?  loading,TResult Function( AdminPresenceLoadedState value)?  loaded,TResult Function( AdminPresenceErrorState value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AdminPresenceLoadingState() when loading != null:
return loading(_that);case AdminPresenceLoadedState() when loaded != null:
return loaded(_that);case AdminPresenceErrorState() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AdminPresenceLoadingState value)  loading,required TResult Function( AdminPresenceLoadedState value)  loaded,required TResult Function( AdminPresenceErrorState value)  error,}){
final _that = this;
switch (_that) {
case AdminPresenceLoadingState():
return loading(_that);case AdminPresenceLoadedState():
return loaded(_that);case AdminPresenceErrorState():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AdminPresenceLoadingState value)?  loading,TResult? Function( AdminPresenceLoadedState value)?  loaded,TResult? Function( AdminPresenceErrorState value)?  error,}){
final _that = this;
switch (_that) {
case AdminPresenceLoadingState() when loading != null:
return loading(_that);case AdminPresenceLoadedState() when loaded != null:
return loaded(_that);case AdminPresenceErrorState() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AdminPresenceWindow window)?  loading,TResult Function( AdminPresenceWindow window,  List<AdminPresenceEntity> entries,  List<AdminPresenceLocationEntity> locations,  DateTime now,  bool truncated)?  loaded,TResult Function( AdminPresenceWindow window)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AdminPresenceLoadingState() when loading != null:
return loading(_that.window);case AdminPresenceLoadedState() when loaded != null:
return loaded(_that.window,_that.entries,_that.locations,_that.now,_that.truncated);case AdminPresenceErrorState() when error != null:
return error(_that.window);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AdminPresenceWindow window)  loading,required TResult Function( AdminPresenceWindow window,  List<AdminPresenceEntity> entries,  List<AdminPresenceLocationEntity> locations,  DateTime now,  bool truncated)  loaded,required TResult Function( AdminPresenceWindow window)  error,}) {final _that = this;
switch (_that) {
case AdminPresenceLoadingState():
return loading(_that.window);case AdminPresenceLoadedState():
return loaded(_that.window,_that.entries,_that.locations,_that.now,_that.truncated);case AdminPresenceErrorState():
return error(_that.window);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AdminPresenceWindow window)?  loading,TResult? Function( AdminPresenceWindow window,  List<AdminPresenceEntity> entries,  List<AdminPresenceLocationEntity> locations,  DateTime now,  bool truncated)?  loaded,TResult? Function( AdminPresenceWindow window)?  error,}) {final _that = this;
switch (_that) {
case AdminPresenceLoadingState() when loading != null:
return loading(_that.window);case AdminPresenceLoadedState() when loaded != null:
return loaded(_that.window,_that.entries,_that.locations,_that.now,_that.truncated);case AdminPresenceErrorState() when error != null:
return error(_that.window);case _:
  return null;

}
}

}

/// @nodoc


class AdminPresenceLoadingState extends AdminPresenceState {
  const AdminPresenceLoadingState({required this.window}): super._();
  

@override final  AdminPresenceWindow window;

/// Create a copy of AdminPresenceState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminPresenceLoadingStateCopyWith<AdminPresenceLoadingState> get copyWith => _$AdminPresenceLoadingStateCopyWithImpl<AdminPresenceLoadingState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminPresenceLoadingState&&(identical(other.window, window) || other.window == window));
}


@override
int get hashCode {
    return Object.hash(runtimeType,window);
}

@override
String toString() {
    return 'AdminPresenceState.loading(window: $window)';
}


}

/// @nodoc
abstract mixin class $AdminPresenceLoadingStateCopyWith<$Res> implements $AdminPresenceStateCopyWith<$Res> {
  factory $AdminPresenceLoadingStateCopyWith(AdminPresenceLoadingState value, $Res Function(AdminPresenceLoadingState) _then) = _$AdminPresenceLoadingStateCopyWithImpl;
@override @useResult
$Res call({
 AdminPresenceWindow window
});




}
/// @nodoc
class _$AdminPresenceLoadingStateCopyWithImpl<$Res>
    implements $AdminPresenceLoadingStateCopyWith<$Res> {
  _$AdminPresenceLoadingStateCopyWithImpl(this._self, this._then);

  final AdminPresenceLoadingState _self;
  final $Res Function(AdminPresenceLoadingState) _then;

/// Create a copy of AdminPresenceState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? window = null,}) {
  return _then(AdminPresenceLoadingState(
window: null == window ? _self.window : window // ignore: cast_nullable_to_non_nullable
as AdminPresenceWindow,
  ));
}


}

/// @nodoc


class AdminPresenceLoadedState extends AdminPresenceState {
  const AdminPresenceLoadedState({required this.window, required  List<AdminPresenceEntity> entries, required  List<AdminPresenceLocationEntity> locations, required this.now, this.truncated = false}): _entries = entries,_locations = locations,super._();
  

@override final  AdminPresenceWindow window;
 final  List<AdminPresenceEntity> _entries;
 List<AdminPresenceEntity> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}

 final  List<AdminPresenceLocationEntity> _locations;
 List<AdminPresenceLocationEntity> get locations {
  if (_locations is EqualUnmodifiableListView) return _locations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_locations);
}

 final  DateTime now;
@JsonKey() final  bool truncated;

/// Create a copy of AdminPresenceState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminPresenceLoadedStateCopyWith<AdminPresenceLoadedState> get copyWith => _$AdminPresenceLoadedStateCopyWithImpl<AdminPresenceLoadedState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminPresenceLoadedState&&(identical(other.window, window) || other.window == window)&&const DeepCollectionEquality().equals(other.entries, _entries)&&const DeepCollectionEquality().equals(other.locations, _locations)&&(identical(other.now, now) || other.now == now)&&(identical(other.truncated, truncated) || other.truncated == truncated));
}


@override
int get hashCode {
    return Object.hash(runtimeType,window,const DeepCollectionEquality().hash(_entries),const DeepCollectionEquality().hash(_locations),now,truncated);
}

@override
String toString() {
    return 'AdminPresenceState.loaded(window: $window, entries: $entries, locations: $locations, now: $now, truncated: $truncated)';
}


}

/// @nodoc
abstract mixin class $AdminPresenceLoadedStateCopyWith<$Res> implements $AdminPresenceStateCopyWith<$Res> {
  factory $AdminPresenceLoadedStateCopyWith(AdminPresenceLoadedState value, $Res Function(AdminPresenceLoadedState) _then) = _$AdminPresenceLoadedStateCopyWithImpl;
@override @useResult
$Res call({
 AdminPresenceWindow window, List<AdminPresenceEntity> entries, List<AdminPresenceLocationEntity> locations, DateTime now, bool truncated
});




}
/// @nodoc
class _$AdminPresenceLoadedStateCopyWithImpl<$Res>
    implements $AdminPresenceLoadedStateCopyWith<$Res> {
  _$AdminPresenceLoadedStateCopyWithImpl(this._self, this._then);

  final AdminPresenceLoadedState _self;
  final $Res Function(AdminPresenceLoadedState) _then;

/// Create a copy of AdminPresenceState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? window = null,Object? entries = null,Object? locations = null,Object? now = null,Object? truncated = null,}) {
  return _then(AdminPresenceLoadedState(
window: null == window ? _self.window : window // ignore: cast_nullable_to_non_nullable
as AdminPresenceWindow,entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<AdminPresenceEntity>,locations: null == locations ? _self._locations : locations // ignore: cast_nullable_to_non_nullable
as List<AdminPresenceLocationEntity>,now: null == now ? _self.now : now // ignore: cast_nullable_to_non_nullable
as DateTime,truncated: null == truncated ? _self.truncated : truncated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class AdminPresenceErrorState extends AdminPresenceState {
  const AdminPresenceErrorState({required this.window}): super._();
  

@override final  AdminPresenceWindow window;

/// Create a copy of AdminPresenceState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminPresenceErrorStateCopyWith<AdminPresenceErrorState> get copyWith => _$AdminPresenceErrorStateCopyWithImpl<AdminPresenceErrorState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminPresenceErrorState&&(identical(other.window, window) || other.window == window));
}


@override
int get hashCode {
    return Object.hash(runtimeType,window);
}

@override
String toString() {
    return 'AdminPresenceState.error(window: $window)';
}


}

/// @nodoc
abstract mixin class $AdminPresenceErrorStateCopyWith<$Res> implements $AdminPresenceStateCopyWith<$Res> {
  factory $AdminPresenceErrorStateCopyWith(AdminPresenceErrorState value, $Res Function(AdminPresenceErrorState) _then) = _$AdminPresenceErrorStateCopyWithImpl;
@override @useResult
$Res call({
 AdminPresenceWindow window
});




}
/// @nodoc
class _$AdminPresenceErrorStateCopyWithImpl<$Res>
    implements $AdminPresenceErrorStateCopyWith<$Res> {
  _$AdminPresenceErrorStateCopyWithImpl(this._self, this._then);

  final AdminPresenceErrorState _self;
  final $Res Function(AdminPresenceErrorState) _then;

/// Create a copy of AdminPresenceState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? window = null,}) {
  return _then(AdminPresenceErrorState(
window: null == window ? _self.window : window // ignore: cast_nullable_to_non_nullable
as AdminPresenceWindow,
  ));
}


}

// dart format on
