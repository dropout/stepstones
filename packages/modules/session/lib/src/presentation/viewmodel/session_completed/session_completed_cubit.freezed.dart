// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_completed_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SessionCompletedState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionCompletedState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SessionCompletedState()';
}


}

/// @nodoc
class $SessionCompletedStateCopyWith<$Res>  {
$SessionCompletedStateCopyWith(SessionCompletedState _, $Res Function(SessionCompletedState) __);
}


/// Adds pattern-matching-related methods to [SessionCompletedState].
extension SessionCompletedStatePatterns on SessionCompletedState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SessionCompletedWaitingState value)?  waiting,TResult Function( SessionCompletedProgressState value)?  progress,TResult Function( SessionCompletedUnavailableState value)?  unavailable,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SessionCompletedWaitingState() when waiting != null:
return waiting(_that);case SessionCompletedProgressState() when progress != null:
return progress(_that);case SessionCompletedUnavailableState() when unavailable != null:
return unavailable(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SessionCompletedWaitingState value)  waiting,required TResult Function( SessionCompletedProgressState value)  progress,required TResult Function( SessionCompletedUnavailableState value)  unavailable,}){
final _that = this;
switch (_that) {
case SessionCompletedWaitingState():
return waiting(_that);case SessionCompletedProgressState():
return progress(_that);case SessionCompletedUnavailableState():
return unavailable(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SessionCompletedWaitingState value)?  waiting,TResult? Function( SessionCompletedProgressState value)?  progress,TResult? Function( SessionCompletedUnavailableState value)?  unavailable,}){
final _that = this;
switch (_that) {
case SessionCompletedWaitingState() when waiting != null:
return waiting(_that);case SessionCompletedProgressState() when progress != null:
return progress(_that);case SessionCompletedUnavailableState() when unavailable != null:
return unavailable(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  waiting,TResult Function( SessionStatsChange change)?  progress,TResult Function()?  unavailable,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SessionCompletedWaitingState() when waiting != null:
return waiting();case SessionCompletedProgressState() when progress != null:
return progress(_that.change);case SessionCompletedUnavailableState() when unavailable != null:
return unavailable();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  waiting,required TResult Function( SessionStatsChange change)  progress,required TResult Function()  unavailable,}) {final _that = this;
switch (_that) {
case SessionCompletedWaitingState():
return waiting();case SessionCompletedProgressState():
return progress(_that.change);case SessionCompletedUnavailableState():
return unavailable();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  waiting,TResult? Function( SessionStatsChange change)?  progress,TResult? Function()?  unavailable,}) {final _that = this;
switch (_that) {
case SessionCompletedWaitingState() when waiting != null:
return waiting();case SessionCompletedProgressState() when progress != null:
return progress(_that.change);case SessionCompletedUnavailableState() when unavailable != null:
return unavailable();case _:
  return null;

}
}

}

/// @nodoc


class SessionCompletedWaitingState implements SessionCompletedState {
  const SessionCompletedWaitingState();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionCompletedWaitingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SessionCompletedState.waiting()';
}


}




/// @nodoc


class SessionCompletedProgressState implements SessionCompletedState {
  const SessionCompletedProgressState({required this.change});
  

 final  SessionStatsChange change;

/// Create a copy of SessionCompletedState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionCompletedProgressStateCopyWith<SessionCompletedProgressState> get copyWith => _$SessionCompletedProgressStateCopyWithImpl<SessionCompletedProgressState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionCompletedProgressState&&(identical(other.change, change) || other.change == change));
}


@override
int get hashCode {
    return Object.hash(runtimeType,change);
}

@override
String toString() {
    return 'SessionCompletedState.progress(change: $change)';
}


}

/// @nodoc
abstract mixin class $SessionCompletedProgressStateCopyWith<$Res> implements $SessionCompletedStateCopyWith<$Res> {
  factory $SessionCompletedProgressStateCopyWith(SessionCompletedProgressState value, $Res Function(SessionCompletedProgressState) _then) = _$SessionCompletedProgressStateCopyWithImpl;
@useResult
$Res call({
 SessionStatsChange change
});


$SessionStatsChangeCopyWith<$Res> get change;

}
/// @nodoc
class _$SessionCompletedProgressStateCopyWithImpl<$Res>
    implements $SessionCompletedProgressStateCopyWith<$Res> {
  _$SessionCompletedProgressStateCopyWithImpl(this._self, this._then);

  final SessionCompletedProgressState _self;
  final $Res Function(SessionCompletedProgressState) _then;

/// Create a copy of SessionCompletedState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? change = null,}) {
  return _then(SessionCompletedProgressState(
change: null == change ? _self.change : change // ignore: cast_nullable_to_non_nullable
as SessionStatsChange,
  ));
}

/// Create a copy of SessionCompletedState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionStatsChangeCopyWith<$Res> get change {
  
  return $SessionStatsChangeCopyWith<$Res>(_self.change, (value) {
    return _then(_self.copyWith(change: value));
  });
}
}

/// @nodoc


class SessionCompletedUnavailableState implements SessionCompletedState {
  const SessionCompletedUnavailableState();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionCompletedUnavailableState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SessionCompletedState.unavailable()';
}


}




// dart format on
