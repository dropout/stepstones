// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timer_completed_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TimerCompletedEvent {

 String get profileId; String get sessionId; CompletedSessionType get type; DateTime get timestamp;
/// Create a copy of TimerCompletedEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimerCompletedEventCopyWith<TimerCompletedEvent> get copyWith => _$TimerCompletedEventCopyWithImpl<TimerCompletedEvent>(this as TimerCompletedEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TimerCompletedEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimerCompletedEvent&&(identical(other.profileId, _this.profileId) || other.profileId == _this.profileId)&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp));
}


@override
int get hashCode {
  final _this = this as TimerCompletedEvent;
  return Object.hash(runtimeType,_this.profileId,_this.sessionId,_this.type,_this.timestamp);
}

@override
String toString() {
  final _this = this as TimerCompletedEvent;
  return 'TimerCompletedEvent(profileId: ${_this.profileId}, sessionId: ${_this.sessionId}, type: ${_this.type}, timestamp: ${_this.timestamp})';
}


}

/// @nodoc
abstract mixin class $TimerCompletedEventCopyWith<$Res>  {
  factory $TimerCompletedEventCopyWith(TimerCompletedEvent value, $Res Function(TimerCompletedEvent) _then) = _$TimerCompletedEventCopyWithImpl;
@useResult
$Res call({
 String profileId, String sessionId, CompletedSessionType type, DateTime timestamp
});




}
/// @nodoc
class _$TimerCompletedEventCopyWithImpl<$Res>
    implements $TimerCompletedEventCopyWith<$Res> {
  _$TimerCompletedEventCopyWithImpl(this._self, this._then);

  final TimerCompletedEvent _self;
  final $Res Function(TimerCompletedEvent) _then;

/// Create a copy of TimerCompletedEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? profileId = null,Object? sessionId = null,Object? type = null,Object? timestamp = null,}) {
  return _then(TimerCompletedEvent(
profileId: null == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CompletedSessionType,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [TimerCompletedEvent].
extension TimerCompletedEventPatterns on TimerCompletedEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimerCompletedEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimerCompletedEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimerCompletedEvent value)  $default,){
final _that = this;
switch (_that) {
case _TimerCompletedEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimerCompletedEvent value)?  $default,){
final _that = this;
switch (_that) {
case _TimerCompletedEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String profileId,  String sessionId,  CompletedSessionType type,  DateTime timestamp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimerCompletedEvent() when $default != null:
return $default(_that.profileId,_that.sessionId,_that.type,_that.timestamp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String profileId,  String sessionId,  CompletedSessionType type,  DateTime timestamp)  $default,) {final _that = this;
switch (_that) {
case _TimerCompletedEvent():
return $default(_that.profileId,_that.sessionId,_that.type,_that.timestamp);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String profileId,  String sessionId,  CompletedSessionType type,  DateTime timestamp)?  $default,) {final _that = this;
switch (_that) {
case _TimerCompletedEvent() when $default != null:
return $default(_that.profileId,_that.sessionId,_that.type,_that.timestamp);case _:
  return null;

}
}

}

/// @nodoc


class _TimerCompletedEvent extends TimerCompletedEvent {
   _TimerCompletedEvent({required this.profileId, required this.sessionId, required this.type, required this.timestamp}): super._();
  

@override final  String profileId;
@override final  String sessionId;
@override final  CompletedSessionType type;
@override final  DateTime timestamp;

/// Create a copy of TimerCompletedEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimerCompletedEventCopyWith<_TimerCompletedEvent> get copyWith => __$TimerCompletedEventCopyWithImpl<_TimerCompletedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimerCompletedEvent&&(identical(other.profileId, profileId) || other.profileId == profileId)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.type, type) || other.type == type)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}


@override
int get hashCode {
    return Object.hash(runtimeType,profileId,sessionId,type,timestamp);
}

@override
String toString() {
    return 'TimerCompletedEvent(profileId: $profileId, sessionId: $sessionId, type: $type, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class _$TimerCompletedEventCopyWith<$Res> implements $TimerCompletedEventCopyWith<$Res> {
  factory _$TimerCompletedEventCopyWith(_TimerCompletedEvent value, $Res Function(_TimerCompletedEvent) _then) = __$TimerCompletedEventCopyWithImpl;
@override @useResult
$Res call({
 String profileId, String sessionId, CompletedSessionType type, DateTime timestamp
});




}
/// @nodoc
class __$TimerCompletedEventCopyWithImpl<$Res>
    implements _$TimerCompletedEventCopyWith<$Res> {
  __$TimerCompletedEventCopyWithImpl(this._self, this._then);

  final _TimerCompletedEvent _self;
  final $Res Function(_TimerCompletedEvent) _then;

/// Create a copy of TimerCompletedEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? profileId = null,Object? sessionId = null,Object? type = null,Object? timestamp = null,}) {
  return _then(_TimerCompletedEvent(
profileId: null == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CompletedSessionType,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
