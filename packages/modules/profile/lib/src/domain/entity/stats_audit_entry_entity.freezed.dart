// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stats_audit_entry_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StatsAuditEntryEntity {

 StatsAuditRule get rule; StatsAuditTrigger get trigger;@DateTimeConverter() DateTime get at;@DateTimeOrNullConverter() DateTime? get lastSessionDate;@DateTimeOrNullConverter() DateTime? get sessionStart; int get consecutiveDaysBefore; int get consecutiveDaysAfter; int get milestoneDaysBefore; int get milestoneDaysAfter; bool? get usedCache;@DateTimeConverter() DateTime get expireAt;
/// Create a copy of StatsAuditEntryEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsAuditEntryEntityCopyWith<StatsAuditEntryEntity> get copyWith => _$StatsAuditEntryEntityCopyWithImpl<StatsAuditEntryEntity>(this as StatsAuditEntryEntity, _$identity);

  /// Serializes this StatsAuditEntryEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StatsAuditEntryEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsAuditEntryEntity&&(identical(other.rule, _this.rule) || other.rule == _this.rule)&&(identical(other.trigger, _this.trigger) || other.trigger == _this.trigger)&&(identical(other.at, _this.at) || other.at == _this.at)&&(identical(other.lastSessionDate, _this.lastSessionDate) || other.lastSessionDate == _this.lastSessionDate)&&(identical(other.sessionStart, _this.sessionStart) || other.sessionStart == _this.sessionStart)&&(identical(other.consecutiveDaysBefore, _this.consecutiveDaysBefore) || other.consecutiveDaysBefore == _this.consecutiveDaysBefore)&&(identical(other.consecutiveDaysAfter, _this.consecutiveDaysAfter) || other.consecutiveDaysAfter == _this.consecutiveDaysAfter)&&(identical(other.milestoneDaysBefore, _this.milestoneDaysBefore) || other.milestoneDaysBefore == _this.milestoneDaysBefore)&&(identical(other.milestoneDaysAfter, _this.milestoneDaysAfter) || other.milestoneDaysAfter == _this.milestoneDaysAfter)&&(identical(other.usedCache, _this.usedCache) || other.usedCache == _this.usedCache)&&(identical(other.expireAt, _this.expireAt) || other.expireAt == _this.expireAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StatsAuditEntryEntity;
  return Object.hash(runtimeType,_this.rule,_this.trigger,_this.at,_this.lastSessionDate,_this.sessionStart,_this.consecutiveDaysBefore,_this.consecutiveDaysAfter,_this.milestoneDaysBefore,_this.milestoneDaysAfter,_this.usedCache,_this.expireAt);
}

@override
String toString() {
  final _this = this as StatsAuditEntryEntity;
  return 'StatsAuditEntryEntity(rule: ${_this.rule}, trigger: ${_this.trigger}, at: ${_this.at}, lastSessionDate: ${_this.lastSessionDate}, sessionStart: ${_this.sessionStart}, consecutiveDaysBefore: ${_this.consecutiveDaysBefore}, consecutiveDaysAfter: ${_this.consecutiveDaysAfter}, milestoneDaysBefore: ${_this.milestoneDaysBefore}, milestoneDaysAfter: ${_this.milestoneDaysAfter}, usedCache: ${_this.usedCache}, expireAt: ${_this.expireAt})';
}


}

/// @nodoc
abstract mixin class $StatsAuditEntryEntityCopyWith<$Res>  {
  factory $StatsAuditEntryEntityCopyWith(StatsAuditEntryEntity value, $Res Function(StatsAuditEntryEntity) _then) = _$StatsAuditEntryEntityCopyWithImpl;
@useResult
$Res call({
 StatsAuditRule rule, StatsAuditTrigger trigger,@DateTimeConverter() DateTime at,@DateTimeOrNullConverter() DateTime? lastSessionDate,@DateTimeOrNullConverter() DateTime? sessionStart, int consecutiveDaysBefore, int consecutiveDaysAfter, int milestoneDaysBefore, int milestoneDaysAfter, bool? usedCache,@DateTimeConverter() DateTime expireAt
});




}
/// @nodoc
class _$StatsAuditEntryEntityCopyWithImpl<$Res>
    implements $StatsAuditEntryEntityCopyWith<$Res> {
  _$StatsAuditEntryEntityCopyWithImpl(this._self, this._then);

  final StatsAuditEntryEntity _self;
  final $Res Function(StatsAuditEntryEntity) _then;

/// Create a copy of StatsAuditEntryEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rule = null,Object? trigger = null,Object? at = null,Object? lastSessionDate = freezed,Object? sessionStart = freezed,Object? consecutiveDaysBefore = null,Object? consecutiveDaysAfter = null,Object? milestoneDaysBefore = null,Object? milestoneDaysAfter = null,Object? usedCache = freezed,Object? expireAt = null,}) {
  return _then(StatsAuditEntryEntity(
rule: null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as StatsAuditRule,trigger: null == trigger ? _self.trigger : trigger // ignore: cast_nullable_to_non_nullable
as StatsAuditTrigger,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,lastSessionDate: freezed == lastSessionDate ? _self.lastSessionDate : lastSessionDate // ignore: cast_nullable_to_non_nullable
as DateTime?,sessionStart: freezed == sessionStart ? _self.sessionStart : sessionStart // ignore: cast_nullable_to_non_nullable
as DateTime?,consecutiveDaysBefore: null == consecutiveDaysBefore ? _self.consecutiveDaysBefore : consecutiveDaysBefore // ignore: cast_nullable_to_non_nullable
as int,consecutiveDaysAfter: null == consecutiveDaysAfter ? _self.consecutiveDaysAfter : consecutiveDaysAfter // ignore: cast_nullable_to_non_nullable
as int,milestoneDaysBefore: null == milestoneDaysBefore ? _self.milestoneDaysBefore : milestoneDaysBefore // ignore: cast_nullable_to_non_nullable
as int,milestoneDaysAfter: null == milestoneDaysAfter ? _self.milestoneDaysAfter : milestoneDaysAfter // ignore: cast_nullable_to_non_nullable
as int,usedCache: freezed == usedCache ? _self.usedCache : usedCache // ignore: cast_nullable_to_non_nullable
as bool?,expireAt: null == expireAt ? _self.expireAt : expireAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [StatsAuditEntryEntity].
extension StatsAuditEntryEntityPatterns on StatsAuditEntryEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatsAuditEntryEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatsAuditEntryEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatsAuditEntryEntity value)  $default,){
final _that = this;
switch (_that) {
case _StatsAuditEntryEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatsAuditEntryEntity value)?  $default,){
final _that = this;
switch (_that) {
case _StatsAuditEntryEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StatsAuditRule rule,  StatsAuditTrigger trigger, @DateTimeConverter()  DateTime at, @DateTimeOrNullConverter()  DateTime? lastSessionDate, @DateTimeOrNullConverter()  DateTime? sessionStart,  int consecutiveDaysBefore,  int consecutiveDaysAfter,  int milestoneDaysBefore,  int milestoneDaysAfter,  bool? usedCache, @DateTimeConverter()  DateTime expireAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatsAuditEntryEntity() when $default != null:
return $default(_that.rule,_that.trigger,_that.at,_that.lastSessionDate,_that.sessionStart,_that.consecutiveDaysBefore,_that.consecutiveDaysAfter,_that.milestoneDaysBefore,_that.milestoneDaysAfter,_that.usedCache,_that.expireAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StatsAuditRule rule,  StatsAuditTrigger trigger, @DateTimeConverter()  DateTime at, @DateTimeOrNullConverter()  DateTime? lastSessionDate, @DateTimeOrNullConverter()  DateTime? sessionStart,  int consecutiveDaysBefore,  int consecutiveDaysAfter,  int milestoneDaysBefore,  int milestoneDaysAfter,  bool? usedCache, @DateTimeConverter()  DateTime expireAt)  $default,) {final _that = this;
switch (_that) {
case _StatsAuditEntryEntity():
return $default(_that.rule,_that.trigger,_that.at,_that.lastSessionDate,_that.sessionStart,_that.consecutiveDaysBefore,_that.consecutiveDaysAfter,_that.milestoneDaysBefore,_that.milestoneDaysAfter,_that.usedCache,_that.expireAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StatsAuditRule rule,  StatsAuditTrigger trigger, @DateTimeConverter()  DateTime at, @DateTimeOrNullConverter()  DateTime? lastSessionDate, @DateTimeOrNullConverter()  DateTime? sessionStart,  int consecutiveDaysBefore,  int consecutiveDaysAfter,  int milestoneDaysBefore,  int milestoneDaysAfter,  bool? usedCache, @DateTimeConverter()  DateTime expireAt)?  $default,) {final _that = this;
switch (_that) {
case _StatsAuditEntryEntity() when $default != null:
return $default(_that.rule,_that.trigger,_that.at,_that.lastSessionDate,_that.sessionStart,_that.consecutiveDaysBefore,_that.consecutiveDaysAfter,_that.milestoneDaysBefore,_that.milestoneDaysAfter,_that.usedCache,_that.expireAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatsAuditEntryEntity extends StatsAuditEntryEntity {
  const _StatsAuditEntryEntity({required this.rule, required this.trigger, @DateTimeConverter() required this.at, @DateTimeOrNullConverter() this.lastSessionDate, @DateTimeOrNullConverter() this.sessionStart, required this.consecutiveDaysBefore, required this.consecutiveDaysAfter, required this.milestoneDaysBefore, required this.milestoneDaysAfter, this.usedCache, @DateTimeConverter() required this.expireAt}): super._();
  factory _StatsAuditEntryEntity.fromJson(Map<String, dynamic> json) => _$StatsAuditEntryEntityFromJson(json);

@override final  StatsAuditRule rule;
@override final  StatsAuditTrigger trigger;
@override@DateTimeConverter() final  DateTime at;
@override@DateTimeOrNullConverter() final  DateTime? lastSessionDate;
@override@DateTimeOrNullConverter() final  DateTime? sessionStart;
@override final  int consecutiveDaysBefore;
@override final  int consecutiveDaysAfter;
@override final  int milestoneDaysBefore;
@override final  int milestoneDaysAfter;
@override final  bool? usedCache;
@override@DateTimeConverter() final  DateTime expireAt;

/// Create a copy of StatsAuditEntryEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatsAuditEntryEntityCopyWith<_StatsAuditEntryEntity> get copyWith => __$StatsAuditEntryEntityCopyWithImpl<_StatsAuditEntryEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatsAuditEntryEntityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatsAuditEntryEntity&&(identical(other.rule, rule) || other.rule == rule)&&(identical(other.trigger, trigger) || other.trigger == trigger)&&(identical(other.at, at) || other.at == at)&&(identical(other.lastSessionDate, lastSessionDate) || other.lastSessionDate == lastSessionDate)&&(identical(other.sessionStart, sessionStart) || other.sessionStart == sessionStart)&&(identical(other.consecutiveDaysBefore, consecutiveDaysBefore) || other.consecutiveDaysBefore == consecutiveDaysBefore)&&(identical(other.consecutiveDaysAfter, consecutiveDaysAfter) || other.consecutiveDaysAfter == consecutiveDaysAfter)&&(identical(other.milestoneDaysBefore, milestoneDaysBefore) || other.milestoneDaysBefore == milestoneDaysBefore)&&(identical(other.milestoneDaysAfter, milestoneDaysAfter) || other.milestoneDaysAfter == milestoneDaysAfter)&&(identical(other.usedCache, usedCache) || other.usedCache == usedCache)&&(identical(other.expireAt, expireAt) || other.expireAt == expireAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,rule,trigger,at,lastSessionDate,sessionStart,consecutiveDaysBefore,consecutiveDaysAfter,milestoneDaysBefore,milestoneDaysAfter,usedCache,expireAt);
}

@override
String toString() {
    return 'StatsAuditEntryEntity(rule: $rule, trigger: $trigger, at: $at, lastSessionDate: $lastSessionDate, sessionStart: $sessionStart, consecutiveDaysBefore: $consecutiveDaysBefore, consecutiveDaysAfter: $consecutiveDaysAfter, milestoneDaysBefore: $milestoneDaysBefore, milestoneDaysAfter: $milestoneDaysAfter, usedCache: $usedCache, expireAt: $expireAt)';
}


}

/// @nodoc
abstract mixin class _$StatsAuditEntryEntityCopyWith<$Res> implements $StatsAuditEntryEntityCopyWith<$Res> {
  factory _$StatsAuditEntryEntityCopyWith(_StatsAuditEntryEntity value, $Res Function(_StatsAuditEntryEntity) _then) = __$StatsAuditEntryEntityCopyWithImpl;
@override @useResult
$Res call({
 StatsAuditRule rule, StatsAuditTrigger trigger,@DateTimeConverter() DateTime at,@DateTimeOrNullConverter() DateTime? lastSessionDate,@DateTimeOrNullConverter() DateTime? sessionStart, int consecutiveDaysBefore, int consecutiveDaysAfter, int milestoneDaysBefore, int milestoneDaysAfter, bool? usedCache,@DateTimeConverter() DateTime expireAt
});




}
/// @nodoc
class __$StatsAuditEntryEntityCopyWithImpl<$Res>
    implements _$StatsAuditEntryEntityCopyWith<$Res> {
  __$StatsAuditEntryEntityCopyWithImpl(this._self, this._then);

  final _StatsAuditEntryEntity _self;
  final $Res Function(_StatsAuditEntryEntity) _then;

/// Create a copy of StatsAuditEntryEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rule = null,Object? trigger = null,Object? at = null,Object? lastSessionDate = freezed,Object? sessionStart = freezed,Object? consecutiveDaysBefore = null,Object? consecutiveDaysAfter = null,Object? milestoneDaysBefore = null,Object? milestoneDaysAfter = null,Object? usedCache = freezed,Object? expireAt = null,}) {
  return _then(_StatsAuditEntryEntity(
rule: null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as StatsAuditRule,trigger: null == trigger ? _self.trigger : trigger // ignore: cast_nullable_to_non_nullable
as StatsAuditTrigger,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,lastSessionDate: freezed == lastSessionDate ? _self.lastSessionDate : lastSessionDate // ignore: cast_nullable_to_non_nullable
as DateTime?,sessionStart: freezed == sessionStart ? _self.sessionStart : sessionStart // ignore: cast_nullable_to_non_nullable
as DateTime?,consecutiveDaysBefore: null == consecutiveDaysBefore ? _self.consecutiveDaysBefore : consecutiveDaysBefore // ignore: cast_nullable_to_non_nullable
as int,consecutiveDaysAfter: null == consecutiveDaysAfter ? _self.consecutiveDaysAfter : consecutiveDaysAfter // ignore: cast_nullable_to_non_nullable
as int,milestoneDaysBefore: null == milestoneDaysBefore ? _self.milestoneDaysBefore : milestoneDaysBefore // ignore: cast_nullable_to_non_nullable
as int,milestoneDaysAfter: null == milestoneDaysAfter ? _self.milestoneDaysAfter : milestoneDaysAfter // ignore: cast_nullable_to_non_nullable
as int,usedCache: freezed == usedCache ? _self.usedCache : usedCache // ignore: cast_nullable_to_non_nullable
as bool?,expireAt: null == expireAt ? _self.expireAt : expireAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
