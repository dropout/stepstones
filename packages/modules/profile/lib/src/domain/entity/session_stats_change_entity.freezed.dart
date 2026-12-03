// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_stats_change_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SessionStatsChangeEntity {

 String get sessionId; ProfileStatsReportEntity get before; ProfileStatsReportEntity get after; DateTime get appliedAt;
/// Create a copy of SessionStatsChangeEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionStatsChangeEntityCopyWith<SessionStatsChangeEntity> get copyWith => _$SessionStatsChangeEntityCopyWithImpl<SessionStatsChangeEntity>(this as SessionStatsChangeEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SessionStatsChangeEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionStatsChangeEntity&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&(identical(other.before, _this.before) || other.before == _this.before)&&(identical(other.after, _this.after) || other.after == _this.after)&&(identical(other.appliedAt, _this.appliedAt) || other.appliedAt == _this.appliedAt));
}


@override
int get hashCode {
  final _this = this as SessionStatsChangeEntity;
  return Object.hash(runtimeType,_this.sessionId,_this.before,_this.after,_this.appliedAt);
}

@override
String toString() {
  final _this = this as SessionStatsChangeEntity;
  return 'SessionStatsChangeEntity(sessionId: ${_this.sessionId}, before: ${_this.before}, after: ${_this.after}, appliedAt: ${_this.appliedAt})';
}


}

/// @nodoc
abstract mixin class $SessionStatsChangeEntityCopyWith<$Res>  {
  factory $SessionStatsChangeEntityCopyWith(SessionStatsChangeEntity value, $Res Function(SessionStatsChangeEntity) _then) = _$SessionStatsChangeEntityCopyWithImpl;
@useResult
$Res call({
 String sessionId, ProfileStatsReportEntity before, ProfileStatsReportEntity after, DateTime appliedAt
});


$ProfileStatsReportEntityCopyWith<$Res> get before;$ProfileStatsReportEntityCopyWith<$Res> get after;

}
/// @nodoc
class _$SessionStatsChangeEntityCopyWithImpl<$Res>
    implements $SessionStatsChangeEntityCopyWith<$Res> {
  _$SessionStatsChangeEntityCopyWithImpl(this._self, this._then);

  final SessionStatsChangeEntity _self;
  final $Res Function(SessionStatsChangeEntity) _then;

/// Create a copy of SessionStatsChangeEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionId = null,Object? before = null,Object? after = null,Object? appliedAt = null,}) {
  return _then(SessionStatsChangeEntity(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,before: null == before ? _self.before : before // ignore: cast_nullable_to_non_nullable
as ProfileStatsReportEntity,after: null == after ? _self.after : after // ignore: cast_nullable_to_non_nullable
as ProfileStatsReportEntity,appliedAt: null == appliedAt ? _self.appliedAt : appliedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of SessionStatsChangeEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileStatsReportEntityCopyWith<$Res> get before {
  
  return $ProfileStatsReportEntityCopyWith<$Res>(_self.before, (value) {
    return _then(_self.copyWith(before: value));
  });
}/// Create a copy of SessionStatsChangeEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileStatsReportEntityCopyWith<$Res> get after {
  
  return $ProfileStatsReportEntityCopyWith<$Res>(_self.after, (value) {
    return _then(_self.copyWith(after: value));
  });
}
}


/// Adds pattern-matching-related methods to [SessionStatsChangeEntity].
extension SessionStatsChangeEntityPatterns on SessionStatsChangeEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionStatsChangeEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionStatsChangeEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionStatsChangeEntity value)  $default,){
final _that = this;
switch (_that) {
case _SessionStatsChangeEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionStatsChangeEntity value)?  $default,){
final _that = this;
switch (_that) {
case _SessionStatsChangeEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sessionId,  ProfileStatsReportEntity before,  ProfileStatsReportEntity after,  DateTime appliedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionStatsChangeEntity() when $default != null:
return $default(_that.sessionId,_that.before,_that.after,_that.appliedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sessionId,  ProfileStatsReportEntity before,  ProfileStatsReportEntity after,  DateTime appliedAt)  $default,) {final _that = this;
switch (_that) {
case _SessionStatsChangeEntity():
return $default(_that.sessionId,_that.before,_that.after,_that.appliedAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sessionId,  ProfileStatsReportEntity before,  ProfileStatsReportEntity after,  DateTime appliedAt)?  $default,) {final _that = this;
switch (_that) {
case _SessionStatsChangeEntity() when $default != null:
return $default(_that.sessionId,_that.before,_that.after,_that.appliedAt);case _:
  return null;

}
}

}

/// @nodoc


class _SessionStatsChangeEntity implements SessionStatsChangeEntity {
  const _SessionStatsChangeEntity({required this.sessionId, required this.before, required this.after, required this.appliedAt});
  

@override final  String sessionId;
@override final  ProfileStatsReportEntity before;
@override final  ProfileStatsReportEntity after;
@override final  DateTime appliedAt;

/// Create a copy of SessionStatsChangeEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionStatsChangeEntityCopyWith<_SessionStatsChangeEntity> get copyWith => __$SessionStatsChangeEntityCopyWithImpl<_SessionStatsChangeEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionStatsChangeEntity&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.before, before) || other.before == before)&&(identical(other.after, after) || other.after == after)&&(identical(other.appliedAt, appliedAt) || other.appliedAt == appliedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sessionId,before,after,appliedAt);
}

@override
String toString() {
    return 'SessionStatsChangeEntity(sessionId: $sessionId, before: $before, after: $after, appliedAt: $appliedAt)';
}


}

/// @nodoc
abstract mixin class _$SessionStatsChangeEntityCopyWith<$Res> implements $SessionStatsChangeEntityCopyWith<$Res> {
  factory _$SessionStatsChangeEntityCopyWith(_SessionStatsChangeEntity value, $Res Function(_SessionStatsChangeEntity) _then) = __$SessionStatsChangeEntityCopyWithImpl;
@override @useResult
$Res call({
 String sessionId, ProfileStatsReportEntity before, ProfileStatsReportEntity after, DateTime appliedAt
});


@override $ProfileStatsReportEntityCopyWith<$Res> get before;@override $ProfileStatsReportEntityCopyWith<$Res> get after;

}
/// @nodoc
class __$SessionStatsChangeEntityCopyWithImpl<$Res>
    implements _$SessionStatsChangeEntityCopyWith<$Res> {
  __$SessionStatsChangeEntityCopyWithImpl(this._self, this._then);

  final _SessionStatsChangeEntity _self;
  final $Res Function(_SessionStatsChangeEntity) _then;

/// Create a copy of SessionStatsChangeEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? before = null,Object? after = null,Object? appliedAt = null,}) {
  return _then(_SessionStatsChangeEntity(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,before: null == before ? _self.before : before // ignore: cast_nullable_to_non_nullable
as ProfileStatsReportEntity,after: null == after ? _self.after : after // ignore: cast_nullable_to_non_nullable
as ProfileStatsReportEntity,appliedAt: null == appliedAt ? _self.appliedAt : appliedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of SessionStatsChangeEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileStatsReportEntityCopyWith<$Res> get before {
  
  return $ProfileStatsReportEntityCopyWith<$Res>(_self.before, (value) {
    return _then(_self.copyWith(before: value));
  });
}/// Create a copy of SessionStatsChangeEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileStatsReportEntityCopyWith<$Res> get after {
  
  return $ProfileStatsReportEntityCopyWith<$Res>(_self.after, (value) {
    return _then(_self.copyWith(after: value));
  });
}
}

// dart format on
