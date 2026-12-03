// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_completed_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SessionCompletedEvent {

 String get sessionId; String get profileId; SessionType get type; DateTime get startTime; DateTime get endTime; Duration get duration; List<String> get completedChantIds; DateTime get timestamp;
/// Create a copy of SessionCompletedEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionCompletedEventCopyWith<SessionCompletedEvent> get copyWith => _$SessionCompletedEventCopyWithImpl<SessionCompletedEvent>(this as SessionCompletedEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SessionCompletedEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionCompletedEvent&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&(identical(other.profileId, _this.profileId) || other.profileId == _this.profileId)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.startTime, _this.startTime) || other.startTime == _this.startTime)&&(identical(other.endTime, _this.endTime) || other.endTime == _this.endTime)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&const DeepCollectionEquality().equals(other.completedChantIds, _this.completedChantIds)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp));
}


@override
int get hashCode {
  final _this = this as SessionCompletedEvent;
  return Object.hash(runtimeType,_this.sessionId,_this.profileId,_this.type,_this.startTime,_this.endTime,_this.duration,const DeepCollectionEquality().hash(_this.completedChantIds),_this.timestamp);
}

@override
String toString() {
  final _this = this as SessionCompletedEvent;
  return 'SessionCompletedEvent(sessionId: ${_this.sessionId}, profileId: ${_this.profileId}, type: ${_this.type}, startTime: ${_this.startTime}, endTime: ${_this.endTime}, duration: ${_this.duration}, completedChantIds: ${_this.completedChantIds}, timestamp: ${_this.timestamp})';
}


}

/// @nodoc
abstract mixin class $SessionCompletedEventCopyWith<$Res>  {
  factory $SessionCompletedEventCopyWith(SessionCompletedEvent value, $Res Function(SessionCompletedEvent) _then) = _$SessionCompletedEventCopyWithImpl;
@useResult
$Res call({
 String sessionId, String profileId, SessionType type, DateTime startTime, DateTime endTime, Duration duration, List<String> completedChantIds, DateTime timestamp
});




}
/// @nodoc
class _$SessionCompletedEventCopyWithImpl<$Res>
    implements $SessionCompletedEventCopyWith<$Res> {
  _$SessionCompletedEventCopyWithImpl(this._self, this._then);

  final SessionCompletedEvent _self;
  final $Res Function(SessionCompletedEvent) _then;

/// Create a copy of SessionCompletedEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionId = null,Object? profileId = null,Object? type = null,Object? startTime = null,Object? endTime = null,Object? duration = null,Object? completedChantIds = null,Object? timestamp = null,}) {
  return _then(SessionCompletedEvent(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,profileId: null == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as SessionType,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as DateTime,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,completedChantIds: null == completedChantIds ? _self.completedChantIds : completedChantIds // ignore: cast_nullable_to_non_nullable
as List<String>,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionCompletedEvent].
extension SessionCompletedEventPatterns on SessionCompletedEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionCompletedEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionCompletedEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionCompletedEvent value)  $default,){
final _that = this;
switch (_that) {
case _SessionCompletedEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionCompletedEvent value)?  $default,){
final _that = this;
switch (_that) {
case _SessionCompletedEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sessionId,  String profileId,  SessionType type,  DateTime startTime,  DateTime endTime,  Duration duration,  List<String> completedChantIds,  DateTime timestamp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionCompletedEvent() when $default != null:
return $default(_that.sessionId,_that.profileId,_that.type,_that.startTime,_that.endTime,_that.duration,_that.completedChantIds,_that.timestamp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sessionId,  String profileId,  SessionType type,  DateTime startTime,  DateTime endTime,  Duration duration,  List<String> completedChantIds,  DateTime timestamp)  $default,) {final _that = this;
switch (_that) {
case _SessionCompletedEvent():
return $default(_that.sessionId,_that.profileId,_that.type,_that.startTime,_that.endTime,_that.duration,_that.completedChantIds,_that.timestamp);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sessionId,  String profileId,  SessionType type,  DateTime startTime,  DateTime endTime,  Duration duration,  List<String> completedChantIds,  DateTime timestamp)?  $default,) {final _that = this;
switch (_that) {
case _SessionCompletedEvent() when $default != null:
return $default(_that.sessionId,_that.profileId,_that.type,_that.startTime,_that.endTime,_that.duration,_that.completedChantIds,_that.timestamp);case _:
  return null;

}
}

}

/// @nodoc


class _SessionCompletedEvent implements SessionCompletedEvent {
  const _SessionCompletedEvent({required this.sessionId, required this.profileId, required this.type, required this.startTime, required this.endTime, required this.duration,  List<String> completedChantIds = const [], required this.timestamp}): _completedChantIds = completedChantIds;
  

@override final  String sessionId;
@override final  String profileId;
@override final  SessionType type;
@override final  DateTime startTime;
@override final  DateTime endTime;
@override final  Duration duration;
 final  List<String> _completedChantIds;
@override@JsonKey() List<String> get completedChantIds {
  if (_completedChantIds is EqualUnmodifiableListView) return _completedChantIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_completedChantIds);
}

@override final  DateTime timestamp;

/// Create a copy of SessionCompletedEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionCompletedEventCopyWith<_SessionCompletedEvent> get copyWith => __$SessionCompletedEventCopyWithImpl<_SessionCompletedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionCompletedEvent&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.profileId, profileId) || other.profileId == profileId)&&(identical(other.type, type) || other.type == type)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.duration, duration) || other.duration == duration)&&const DeepCollectionEquality().equals(other.completedChantIds, _completedChantIds)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sessionId,profileId,type,startTime,endTime,duration,const DeepCollectionEquality().hash(_completedChantIds),timestamp);
}

@override
String toString() {
    return 'SessionCompletedEvent(sessionId: $sessionId, profileId: $profileId, type: $type, startTime: $startTime, endTime: $endTime, duration: $duration, completedChantIds: $completedChantIds, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class _$SessionCompletedEventCopyWith<$Res> implements $SessionCompletedEventCopyWith<$Res> {
  factory _$SessionCompletedEventCopyWith(_SessionCompletedEvent value, $Res Function(_SessionCompletedEvent) _then) = __$SessionCompletedEventCopyWithImpl;
@override @useResult
$Res call({
 String sessionId, String profileId, SessionType type, DateTime startTime, DateTime endTime, Duration duration, List<String> completedChantIds, DateTime timestamp
});




}
/// @nodoc
class __$SessionCompletedEventCopyWithImpl<$Res>
    implements _$SessionCompletedEventCopyWith<$Res> {
  __$SessionCompletedEventCopyWithImpl(this._self, this._then);

  final _SessionCompletedEvent _self;
  final $Res Function(_SessionCompletedEvent) _then;

/// Create a copy of SessionCompletedEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? profileId = null,Object? type = null,Object? startTime = null,Object? endTime = null,Object? duration = null,Object? completedChantIds = null,Object? timestamp = null,}) {
  return _then(_SessionCompletedEvent(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,profileId: null == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as SessionType,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as DateTime,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,completedChantIds: null == completedChantIds ? _self._completedChantIds : completedChantIds // ignore: cast_nullable_to_non_nullable
as List<String>,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
