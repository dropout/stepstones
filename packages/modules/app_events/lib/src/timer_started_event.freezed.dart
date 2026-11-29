// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timer_started_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TimerStartedEvent {

 DateTime get timestamp;
/// Create a copy of TimerStartedEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimerStartedEventCopyWith<TimerStartedEvent> get copyWith => _$TimerStartedEventCopyWithImpl<TimerStartedEvent>(this as TimerStartedEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TimerStartedEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimerStartedEvent&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp));
}


@override
int get hashCode {
  final _this = this as TimerStartedEvent;
  return Object.hash(runtimeType,_this.timestamp);
}

@override
String toString() {
  final _this = this as TimerStartedEvent;
  return 'TimerStartedEvent(timestamp: ${_this.timestamp})';
}


}

/// @nodoc
abstract mixin class $TimerStartedEventCopyWith<$Res>  {
  factory $TimerStartedEventCopyWith(TimerStartedEvent value, $Res Function(TimerStartedEvent) _then) = _$TimerStartedEventCopyWithImpl;
@useResult
$Res call({
 DateTime timestamp
});




}
/// @nodoc
class _$TimerStartedEventCopyWithImpl<$Res>
    implements $TimerStartedEventCopyWith<$Res> {
  _$TimerStartedEventCopyWithImpl(this._self, this._then);

  final TimerStartedEvent _self;
  final $Res Function(TimerStartedEvent) _then;

/// Create a copy of TimerStartedEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? timestamp = null,}) {
  return _then(TimerStartedEvent(
timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [TimerStartedEvent].
extension TimerStartedEventPatterns on TimerStartedEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimerStartedEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimerStartedEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimerStartedEvent value)  $default,){
final _that = this;
switch (_that) {
case _TimerStartedEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimerStartedEvent value)?  $default,){
final _that = this;
switch (_that) {
case _TimerStartedEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime timestamp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimerStartedEvent() when $default != null:
return $default(_that.timestamp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime timestamp)  $default,) {final _that = this;
switch (_that) {
case _TimerStartedEvent():
return $default(_that.timestamp);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime timestamp)?  $default,) {final _that = this;
switch (_that) {
case _TimerStartedEvent() when $default != null:
return $default(_that.timestamp);case _:
  return null;

}
}

}

/// @nodoc


class _TimerStartedEvent extends TimerStartedEvent {
   _TimerStartedEvent({required this.timestamp}): super._();
  

@override final  DateTime timestamp;

/// Create a copy of TimerStartedEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimerStartedEventCopyWith<_TimerStartedEvent> get copyWith => __$TimerStartedEventCopyWithImpl<_TimerStartedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimerStartedEvent&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}


@override
int get hashCode {
    return Object.hash(runtimeType,timestamp);
}

@override
String toString() {
    return 'TimerStartedEvent(timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class _$TimerStartedEventCopyWith<$Res> implements $TimerStartedEventCopyWith<$Res> {
  factory _$TimerStartedEventCopyWith(_TimerStartedEvent value, $Res Function(_TimerStartedEvent) _then) = __$TimerStartedEventCopyWithImpl;
@override @useResult
$Res call({
 DateTime timestamp
});




}
/// @nodoc
class __$TimerStartedEventCopyWithImpl<$Res>
    implements _$TimerStartedEventCopyWith<$Res> {
  __$TimerStartedEventCopyWithImpl(this._self, this._then);

  final _TimerStartedEvent _self;
  final $Res Function(_TimerStartedEvent) _then;

/// Create a copy of TimerStartedEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? timestamp = null,}) {
  return _then(_TimerStartedEvent(
timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
