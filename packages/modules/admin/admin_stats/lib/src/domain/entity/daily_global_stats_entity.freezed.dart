// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'daily_global_stats_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DailyGlobalStatsEntity {

 DateTime get day; GlobalStatsEntity get stats;
/// Create a copy of DailyGlobalStatsEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyGlobalStatsEntityCopyWith<DailyGlobalStatsEntity> get copyWith => _$DailyGlobalStatsEntityCopyWithImpl<DailyGlobalStatsEntity>(this as DailyGlobalStatsEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DailyGlobalStatsEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyGlobalStatsEntity&&(identical(other.day, _this.day) || other.day == _this.day)&&(identical(other.stats, _this.stats) || other.stats == _this.stats));
}


@override
int get hashCode {
  final _this = this as DailyGlobalStatsEntity;
  return Object.hash(runtimeType,_this.day,_this.stats);
}

@override
String toString() {
  final _this = this as DailyGlobalStatsEntity;
  return 'DailyGlobalStatsEntity(day: ${_this.day}, stats: ${_this.stats})';
}


}

/// @nodoc
abstract mixin class $DailyGlobalStatsEntityCopyWith<$Res>  {
  factory $DailyGlobalStatsEntityCopyWith(DailyGlobalStatsEntity value, $Res Function(DailyGlobalStatsEntity) _then) = _$DailyGlobalStatsEntityCopyWithImpl;
@useResult
$Res call({
 DateTime day, GlobalStatsEntity stats
});


$GlobalStatsEntityCopyWith<$Res> get stats;

}
/// @nodoc
class _$DailyGlobalStatsEntityCopyWithImpl<$Res>
    implements $DailyGlobalStatsEntityCopyWith<$Res> {
  _$DailyGlobalStatsEntityCopyWithImpl(this._self, this._then);

  final DailyGlobalStatsEntity _self;
  final $Res Function(DailyGlobalStatsEntity) _then;

/// Create a copy of DailyGlobalStatsEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? day = null,Object? stats = null,}) {
  return _then(DailyGlobalStatsEntity(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as GlobalStatsEntity,
  ));
}
/// Create a copy of DailyGlobalStatsEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GlobalStatsEntityCopyWith<$Res> get stats {
  
  return $GlobalStatsEntityCopyWith<$Res>(_self.stats, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}


/// Adds pattern-matching-related methods to [DailyGlobalStatsEntity].
extension DailyGlobalStatsEntityPatterns on DailyGlobalStatsEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailyGlobalStatsEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailyGlobalStatsEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailyGlobalStatsEntity value)  $default,){
final _that = this;
switch (_that) {
case _DailyGlobalStatsEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailyGlobalStatsEntity value)?  $default,){
final _that = this;
switch (_that) {
case _DailyGlobalStatsEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime day,  GlobalStatsEntity stats)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailyGlobalStatsEntity() when $default != null:
return $default(_that.day,_that.stats);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime day,  GlobalStatsEntity stats)  $default,) {final _that = this;
switch (_that) {
case _DailyGlobalStatsEntity():
return $default(_that.day,_that.stats);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime day,  GlobalStatsEntity stats)?  $default,) {final _that = this;
switch (_that) {
case _DailyGlobalStatsEntity() when $default != null:
return $default(_that.day,_that.stats);case _:
  return null;

}
}

}

/// @nodoc


class _DailyGlobalStatsEntity implements DailyGlobalStatsEntity {
  const _DailyGlobalStatsEntity({required this.day, required this.stats});
  

@override final  DateTime day;
@override final  GlobalStatsEntity stats;

/// Create a copy of DailyGlobalStatsEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyGlobalStatsEntityCopyWith<_DailyGlobalStatsEntity> get copyWith => __$DailyGlobalStatsEntityCopyWithImpl<_DailyGlobalStatsEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyGlobalStatsEntity&&(identical(other.day, day) || other.day == day)&&(identical(other.stats, stats) || other.stats == stats));
}


@override
int get hashCode {
    return Object.hash(runtimeType,day,stats);
}

@override
String toString() {
    return 'DailyGlobalStatsEntity(day: $day, stats: $stats)';
}


}

/// @nodoc
abstract mixin class _$DailyGlobalStatsEntityCopyWith<$Res> implements $DailyGlobalStatsEntityCopyWith<$Res> {
  factory _$DailyGlobalStatsEntityCopyWith(_DailyGlobalStatsEntity value, $Res Function(_DailyGlobalStatsEntity) _then) = __$DailyGlobalStatsEntityCopyWithImpl;
@override @useResult
$Res call({
 DateTime day, GlobalStatsEntity stats
});


@override $GlobalStatsEntityCopyWith<$Res> get stats;

}
/// @nodoc
class __$DailyGlobalStatsEntityCopyWithImpl<$Res>
    implements _$DailyGlobalStatsEntityCopyWith<$Res> {
  __$DailyGlobalStatsEntityCopyWithImpl(this._self, this._then);

  final _DailyGlobalStatsEntity _self;
  final $Res Function(_DailyGlobalStatsEntity) _then;

/// Create a copy of DailyGlobalStatsEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? day = null,Object? stats = null,}) {
  return _then(_DailyGlobalStatsEntity(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as GlobalStatsEntity,
  ));
}

/// Create a copy of DailyGlobalStatsEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GlobalStatsEntityCopyWith<$Res> get stats {
  
  return $GlobalStatsEntityCopyWith<$Res>(_self.stats, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}

// dart format on
