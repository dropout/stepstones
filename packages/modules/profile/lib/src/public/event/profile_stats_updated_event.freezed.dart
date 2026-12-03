// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_stats_updated_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileStatsUpdatedEvent {

 String get profileId; ProfileSession get session; SessionStatsChange get change; DateTime get timestamp;
/// Create a copy of ProfileStatsUpdatedEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileStatsUpdatedEventCopyWith<ProfileStatsUpdatedEvent> get copyWith => _$ProfileStatsUpdatedEventCopyWithImpl<ProfileStatsUpdatedEvent>(this as ProfileStatsUpdatedEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProfileStatsUpdatedEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileStatsUpdatedEvent&&(identical(other.profileId, _this.profileId) || other.profileId == _this.profileId)&&(identical(other.session, _this.session) || other.session == _this.session)&&(identical(other.change, _this.change) || other.change == _this.change)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp));
}


@override
int get hashCode {
  final _this = this as ProfileStatsUpdatedEvent;
  return Object.hash(runtimeType,_this.profileId,_this.session,_this.change,_this.timestamp);
}

@override
String toString() {
  final _this = this as ProfileStatsUpdatedEvent;
  return 'ProfileStatsUpdatedEvent(profileId: ${_this.profileId}, session: ${_this.session}, change: ${_this.change}, timestamp: ${_this.timestamp})';
}


}

/// @nodoc
abstract mixin class $ProfileStatsUpdatedEventCopyWith<$Res>  {
  factory $ProfileStatsUpdatedEventCopyWith(ProfileStatsUpdatedEvent value, $Res Function(ProfileStatsUpdatedEvent) _then) = _$ProfileStatsUpdatedEventCopyWithImpl;
@useResult
$Res call({
 String profileId, ProfileSession session, SessionStatsChange change, DateTime timestamp
});


$ProfileSessionCopyWith<$Res> get session;$SessionStatsChangeCopyWith<$Res> get change;

}
/// @nodoc
class _$ProfileStatsUpdatedEventCopyWithImpl<$Res>
    implements $ProfileStatsUpdatedEventCopyWith<$Res> {
  _$ProfileStatsUpdatedEventCopyWithImpl(this._self, this._then);

  final ProfileStatsUpdatedEvent _self;
  final $Res Function(ProfileStatsUpdatedEvent) _then;

/// Create a copy of ProfileStatsUpdatedEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? profileId = null,Object? session = null,Object? change = null,Object? timestamp = null,}) {
  return _then(ProfileStatsUpdatedEvent(
profileId: null == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String,session: null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as ProfileSession,change: null == change ? _self.change : change // ignore: cast_nullable_to_non_nullable
as SessionStatsChange,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of ProfileStatsUpdatedEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileSessionCopyWith<$Res> get session {
  
  return $ProfileSessionCopyWith<$Res>(_self.session, (value) {
    return _then(_self.copyWith(session: value));
  });
}/// Create a copy of ProfileStatsUpdatedEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionStatsChangeCopyWith<$Res> get change {
  
  return $SessionStatsChangeCopyWith<$Res>(_self.change, (value) {
    return _then(_self.copyWith(change: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProfileStatsUpdatedEvent].
extension ProfileStatsUpdatedEventPatterns on ProfileStatsUpdatedEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileStatsUpdatedEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileStatsUpdatedEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileStatsUpdatedEvent value)  $default,){
final _that = this;
switch (_that) {
case _ProfileStatsUpdatedEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileStatsUpdatedEvent value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileStatsUpdatedEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String profileId,  ProfileSession session,  SessionStatsChange change,  DateTime timestamp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileStatsUpdatedEvent() when $default != null:
return $default(_that.profileId,_that.session,_that.change,_that.timestamp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String profileId,  ProfileSession session,  SessionStatsChange change,  DateTime timestamp)  $default,) {final _that = this;
switch (_that) {
case _ProfileStatsUpdatedEvent():
return $default(_that.profileId,_that.session,_that.change,_that.timestamp);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String profileId,  ProfileSession session,  SessionStatsChange change,  DateTime timestamp)?  $default,) {final _that = this;
switch (_that) {
case _ProfileStatsUpdatedEvent() when $default != null:
return $default(_that.profileId,_that.session,_that.change,_that.timestamp);case _:
  return null;

}
}

}

/// @nodoc


class _ProfileStatsUpdatedEvent implements ProfileStatsUpdatedEvent {
  const _ProfileStatsUpdatedEvent({required this.profileId, required this.session, required this.change, required this.timestamp});
  

@override final  String profileId;
@override final  ProfileSession session;
@override final  SessionStatsChange change;
@override final  DateTime timestamp;

/// Create a copy of ProfileStatsUpdatedEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileStatsUpdatedEventCopyWith<_ProfileStatsUpdatedEvent> get copyWith => __$ProfileStatsUpdatedEventCopyWithImpl<_ProfileStatsUpdatedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileStatsUpdatedEvent&&(identical(other.profileId, profileId) || other.profileId == profileId)&&(identical(other.session, session) || other.session == session)&&(identical(other.change, change) || other.change == change)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}


@override
int get hashCode {
    return Object.hash(runtimeType,profileId,session,change,timestamp);
}

@override
String toString() {
    return 'ProfileStatsUpdatedEvent(profileId: $profileId, session: $session, change: $change, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class _$ProfileStatsUpdatedEventCopyWith<$Res> implements $ProfileStatsUpdatedEventCopyWith<$Res> {
  factory _$ProfileStatsUpdatedEventCopyWith(_ProfileStatsUpdatedEvent value, $Res Function(_ProfileStatsUpdatedEvent) _then) = __$ProfileStatsUpdatedEventCopyWithImpl;
@override @useResult
$Res call({
 String profileId, ProfileSession session, SessionStatsChange change, DateTime timestamp
});


@override $ProfileSessionCopyWith<$Res> get session;@override $SessionStatsChangeCopyWith<$Res> get change;

}
/// @nodoc
class __$ProfileStatsUpdatedEventCopyWithImpl<$Res>
    implements _$ProfileStatsUpdatedEventCopyWith<$Res> {
  __$ProfileStatsUpdatedEventCopyWithImpl(this._self, this._then);

  final _ProfileStatsUpdatedEvent _self;
  final $Res Function(_ProfileStatsUpdatedEvent) _then;

/// Create a copy of ProfileStatsUpdatedEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? profileId = null,Object? session = null,Object? change = null,Object? timestamp = null,}) {
  return _then(_ProfileStatsUpdatedEvent(
profileId: null == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String,session: null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as ProfileSession,change: null == change ? _self.change : change // ignore: cast_nullable_to_non_nullable
as SessionStatsChange,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of ProfileStatsUpdatedEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileSessionCopyWith<$Res> get session {
  
  return $ProfileSessionCopyWith<$Res>(_self.session, (value) {
    return _then(_self.copyWith(session: value));
  });
}/// Create a copy of ProfileStatsUpdatedEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionStatsChangeCopyWith<$Res> get change {
  
  return $SessionStatsChangeCopyWith<$Res>(_self.change, (value) {
    return _then(_self.copyWith(change: value));
  });
}
}

// dart format on
