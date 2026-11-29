// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'global_stats_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GlobalStatsEntity {

 int get totalSessions; Duration get totalDuration; Map<String, int> get sessionsByType;
/// Create a copy of GlobalStatsEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GlobalStatsEntityCopyWith<GlobalStatsEntity> get copyWith => _$GlobalStatsEntityCopyWithImpl<GlobalStatsEntity>(this as GlobalStatsEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GlobalStatsEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GlobalStatsEntity&&(identical(other.totalSessions, _this.totalSessions) || other.totalSessions == _this.totalSessions)&&(identical(other.totalDuration, _this.totalDuration) || other.totalDuration == _this.totalDuration)&&const DeepCollectionEquality().equals(other.sessionsByType, _this.sessionsByType));
}


@override
int get hashCode {
  final _this = this as GlobalStatsEntity;
  return Object.hash(runtimeType,_this.totalSessions,_this.totalDuration,const DeepCollectionEquality().hash(_this.sessionsByType));
}

@override
String toString() {
  final _this = this as GlobalStatsEntity;
  return 'GlobalStatsEntity(totalSessions: ${_this.totalSessions}, totalDuration: ${_this.totalDuration}, sessionsByType: ${_this.sessionsByType})';
}


}

/// @nodoc
abstract mixin class $GlobalStatsEntityCopyWith<$Res>  {
  factory $GlobalStatsEntityCopyWith(GlobalStatsEntity value, $Res Function(GlobalStatsEntity) _then) = _$GlobalStatsEntityCopyWithImpl;
@useResult
$Res call({
 int totalSessions, Duration totalDuration, Map<String, int> sessionsByType
});




}
/// @nodoc
class _$GlobalStatsEntityCopyWithImpl<$Res>
    implements $GlobalStatsEntityCopyWith<$Res> {
  _$GlobalStatsEntityCopyWithImpl(this._self, this._then);

  final GlobalStatsEntity _self;
  final $Res Function(GlobalStatsEntity) _then;

/// Create a copy of GlobalStatsEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalSessions = null,Object? totalDuration = null,Object? sessionsByType = null,}) {
  return _then(GlobalStatsEntity(
totalSessions: null == totalSessions ? _self.totalSessions : totalSessions // ignore: cast_nullable_to_non_nullable
as int,totalDuration: null == totalDuration ? _self.totalDuration : totalDuration // ignore: cast_nullable_to_non_nullable
as Duration,sessionsByType: null == sessionsByType ? _self.sessionsByType : sessionsByType // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}

}


/// Adds pattern-matching-related methods to [GlobalStatsEntity].
extension GlobalStatsEntityPatterns on GlobalStatsEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GlobalStatsEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GlobalStatsEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GlobalStatsEntity value)  $default,){
final _that = this;
switch (_that) {
case _GlobalStatsEntity():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GlobalStatsEntity value)?  $default,){
final _that = this;
switch (_that) {
case _GlobalStatsEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalSessions,  Duration totalDuration,  Map<String, int> sessionsByType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GlobalStatsEntity() when $default != null:
return $default(_that.totalSessions,_that.totalDuration,_that.sessionsByType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalSessions,  Duration totalDuration,  Map<String, int> sessionsByType)  $default,) {final _that = this;
switch (_that) {
case _GlobalStatsEntity():
return $default(_that.totalSessions,_that.totalDuration,_that.sessionsByType);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalSessions,  Duration totalDuration,  Map<String, int> sessionsByType)?  $default,) {final _that = this;
switch (_that) {
case _GlobalStatsEntity() when $default != null:
return $default(_that.totalSessions,_that.totalDuration,_that.sessionsByType);case _:
  return null;

}
}

}

/// @nodoc


class _GlobalStatsEntity extends GlobalStatsEntity {
  const _GlobalStatsEntity({this.totalSessions = 0, this.totalDuration = Duration.zero,  Map<String, int> sessionsByType = const {}}): _sessionsByType = sessionsByType,super._();
  

@override@JsonKey() final  int totalSessions;
@override@JsonKey() final  Duration totalDuration;
 final  Map<String, int> _sessionsByType;
@override@JsonKey() Map<String, int> get sessionsByType {
  if (_sessionsByType is EqualUnmodifiableMapView) return _sessionsByType;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_sessionsByType);
}


/// Create a copy of GlobalStatsEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GlobalStatsEntityCopyWith<_GlobalStatsEntity> get copyWith => __$GlobalStatsEntityCopyWithImpl<_GlobalStatsEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GlobalStatsEntity&&(identical(other.totalSessions, totalSessions) || other.totalSessions == totalSessions)&&(identical(other.totalDuration, totalDuration) || other.totalDuration == totalDuration)&&const DeepCollectionEquality().equals(other.sessionsByType, _sessionsByType));
}


@override
int get hashCode {
    return Object.hash(runtimeType,totalSessions,totalDuration,const DeepCollectionEquality().hash(_sessionsByType));
}

@override
String toString() {
    return 'GlobalStatsEntity(totalSessions: $totalSessions, totalDuration: $totalDuration, sessionsByType: $sessionsByType)';
}


}

/// @nodoc
abstract mixin class _$GlobalStatsEntityCopyWith<$Res> implements $GlobalStatsEntityCopyWith<$Res> {
  factory _$GlobalStatsEntityCopyWith(_GlobalStatsEntity value, $Res Function(_GlobalStatsEntity) _then) = __$GlobalStatsEntityCopyWithImpl;
@override @useResult
$Res call({
 int totalSessions, Duration totalDuration, Map<String, int> sessionsByType
});




}
/// @nodoc
class __$GlobalStatsEntityCopyWithImpl<$Res>
    implements _$GlobalStatsEntityCopyWith<$Res> {
  __$GlobalStatsEntityCopyWithImpl(this._self, this._then);

  final _GlobalStatsEntity _self;
  final $Res Function(_GlobalStatsEntity) _then;

/// Create a copy of GlobalStatsEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalSessions = null,Object? totalDuration = null,Object? sessionsByType = null,}) {
  return _then(_GlobalStatsEntity(
totalSessions: null == totalSessions ? _self.totalSessions : totalSessions // ignore: cast_nullable_to_non_nullable
as int,totalDuration: null == totalDuration ? _self.totalDuration : totalDuration // ignore: cast_nullable_to_non_nullable
as Duration,sessionsByType: null == sessionsByType ? _self._sessionsByType : sessionsByType // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}


}

// dart format on
