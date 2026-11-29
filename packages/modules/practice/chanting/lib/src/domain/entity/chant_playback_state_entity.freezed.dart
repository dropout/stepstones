// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chant_playback_state_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChantPlaybackStateEntity {

 ChantPlaybackProcessingState get processingState; bool get playing; Duration get updatePosition; double get speed; DateTime get updateTime; int? get queueIndex;
/// Create a copy of ChantPlaybackStateEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChantPlaybackStateEntityCopyWith<ChantPlaybackStateEntity> get copyWith => _$ChantPlaybackStateEntityCopyWithImpl<ChantPlaybackStateEntity>(this as ChantPlaybackStateEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChantPlaybackStateEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChantPlaybackStateEntity&&(identical(other.processingState, _this.processingState) || other.processingState == _this.processingState)&&(identical(other.playing, _this.playing) || other.playing == _this.playing)&&(identical(other.updatePosition, _this.updatePosition) || other.updatePosition == _this.updatePosition)&&(identical(other.speed, _this.speed) || other.speed == _this.speed)&&(identical(other.updateTime, _this.updateTime) || other.updateTime == _this.updateTime)&&(identical(other.queueIndex, _this.queueIndex) || other.queueIndex == _this.queueIndex));
}


@override
int get hashCode {
  final _this = this as ChantPlaybackStateEntity;
  return Object.hash(runtimeType,_this.processingState,_this.playing,_this.updatePosition,_this.speed,_this.updateTime,_this.queueIndex);
}

@override
String toString() {
  final _this = this as ChantPlaybackStateEntity;
  return 'ChantPlaybackStateEntity(processingState: ${_this.processingState}, playing: ${_this.playing}, updatePosition: ${_this.updatePosition}, speed: ${_this.speed}, updateTime: ${_this.updateTime}, queueIndex: ${_this.queueIndex})';
}


}

/// @nodoc
abstract mixin class $ChantPlaybackStateEntityCopyWith<$Res>  {
  factory $ChantPlaybackStateEntityCopyWith(ChantPlaybackStateEntity value, $Res Function(ChantPlaybackStateEntity) _then) = _$ChantPlaybackStateEntityCopyWithImpl;
@useResult
$Res call({
 ChantPlaybackProcessingState processingState, bool playing, Duration updatePosition, double speed, DateTime updateTime, int? queueIndex
});




}
/// @nodoc
class _$ChantPlaybackStateEntityCopyWithImpl<$Res>
    implements $ChantPlaybackStateEntityCopyWith<$Res> {
  _$ChantPlaybackStateEntityCopyWithImpl(this._self, this._then);

  final ChantPlaybackStateEntity _self;
  final $Res Function(ChantPlaybackStateEntity) _then;

/// Create a copy of ChantPlaybackStateEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? processingState = null,Object? playing = null,Object? updatePosition = null,Object? speed = null,Object? updateTime = null,Object? queueIndex = freezed,}) {
  return _then(ChantPlaybackStateEntity(
processingState: null == processingState ? _self.processingState : processingState // ignore: cast_nullable_to_non_nullable
as ChantPlaybackProcessingState,playing: null == playing ? _self.playing : playing // ignore: cast_nullable_to_non_nullable
as bool,updatePosition: null == updatePosition ? _self.updatePosition : updatePosition // ignore: cast_nullable_to_non_nullable
as Duration,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,updateTime: null == updateTime ? _self.updateTime : updateTime // ignore: cast_nullable_to_non_nullable
as DateTime,queueIndex: freezed == queueIndex ? _self.queueIndex : queueIndex // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChantPlaybackStateEntity].
extension ChantPlaybackStateEntityPatterns on ChantPlaybackStateEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChantPlaybackStateEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChantPlaybackStateEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChantPlaybackStateEntity value)  $default,){
final _that = this;
switch (_that) {
case _ChantPlaybackStateEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChantPlaybackStateEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ChantPlaybackStateEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ChantPlaybackProcessingState processingState,  bool playing,  Duration updatePosition,  double speed,  DateTime updateTime,  int? queueIndex)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChantPlaybackStateEntity() when $default != null:
return $default(_that.processingState,_that.playing,_that.updatePosition,_that.speed,_that.updateTime,_that.queueIndex);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ChantPlaybackProcessingState processingState,  bool playing,  Duration updatePosition,  double speed,  DateTime updateTime,  int? queueIndex)  $default,) {final _that = this;
switch (_that) {
case _ChantPlaybackStateEntity():
return $default(_that.processingState,_that.playing,_that.updatePosition,_that.speed,_that.updateTime,_that.queueIndex);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ChantPlaybackProcessingState processingState,  bool playing,  Duration updatePosition,  double speed,  DateTime updateTime,  int? queueIndex)?  $default,) {final _that = this;
switch (_that) {
case _ChantPlaybackStateEntity() when $default != null:
return $default(_that.processingState,_that.playing,_that.updatePosition,_that.speed,_that.updateTime,_that.queueIndex);case _:
  return null;

}
}

}

/// @nodoc


class _ChantPlaybackStateEntity extends ChantPlaybackStateEntity {
  const _ChantPlaybackStateEntity({this.processingState = ChantPlaybackProcessingState.idle, this.playing = false, this.updatePosition = Duration.zero, this.speed = 1.0, required this.updateTime, this.queueIndex}): super._();
  

@override@JsonKey() final  ChantPlaybackProcessingState processingState;
@override@JsonKey() final  bool playing;
@override@JsonKey() final  Duration updatePosition;
@override@JsonKey() final  double speed;
@override final  DateTime updateTime;
@override final  int? queueIndex;

/// Create a copy of ChantPlaybackStateEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChantPlaybackStateEntityCopyWith<_ChantPlaybackStateEntity> get copyWith => __$ChantPlaybackStateEntityCopyWithImpl<_ChantPlaybackStateEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChantPlaybackStateEntity&&(identical(other.processingState, processingState) || other.processingState == processingState)&&(identical(other.playing, playing) || other.playing == playing)&&(identical(other.updatePosition, updatePosition) || other.updatePosition == updatePosition)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.updateTime, updateTime) || other.updateTime == updateTime)&&(identical(other.queueIndex, queueIndex) || other.queueIndex == queueIndex));
}


@override
int get hashCode {
    return Object.hash(runtimeType,processingState,playing,updatePosition,speed,updateTime,queueIndex);
}

@override
String toString() {
    return 'ChantPlaybackStateEntity(processingState: $processingState, playing: $playing, updatePosition: $updatePosition, speed: $speed, updateTime: $updateTime, queueIndex: $queueIndex)';
}


}

/// @nodoc
abstract mixin class _$ChantPlaybackStateEntityCopyWith<$Res> implements $ChantPlaybackStateEntityCopyWith<$Res> {
  factory _$ChantPlaybackStateEntityCopyWith(_ChantPlaybackStateEntity value, $Res Function(_ChantPlaybackStateEntity) _then) = __$ChantPlaybackStateEntityCopyWithImpl;
@override @useResult
$Res call({
 ChantPlaybackProcessingState processingState, bool playing, Duration updatePosition, double speed, DateTime updateTime, int? queueIndex
});




}
/// @nodoc
class __$ChantPlaybackStateEntityCopyWithImpl<$Res>
    implements _$ChantPlaybackStateEntityCopyWith<$Res> {
  __$ChantPlaybackStateEntityCopyWithImpl(this._self, this._then);

  final _ChantPlaybackStateEntity _self;
  final $Res Function(_ChantPlaybackStateEntity) _then;

/// Create a copy of ChantPlaybackStateEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? processingState = null,Object? playing = null,Object? updatePosition = null,Object? speed = null,Object? updateTime = null,Object? queueIndex = freezed,}) {
  return _then(_ChantPlaybackStateEntity(
processingState: null == processingState ? _self.processingState : processingState // ignore: cast_nullable_to_non_nullable
as ChantPlaybackProcessingState,playing: null == playing ? _self.playing : playing // ignore: cast_nullable_to_non_nullable
as bool,updatePosition: null == updatePosition ? _self.updatePosition : updatePosition // ignore: cast_nullable_to_non_nullable
as Duration,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,updateTime: null == updateTime ? _self.updateTime : updateTime // ignore: cast_nullable_to_non_nullable
as DateTime,queueIndex: freezed == queueIndex ? _self.queueIndex : queueIndex // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
