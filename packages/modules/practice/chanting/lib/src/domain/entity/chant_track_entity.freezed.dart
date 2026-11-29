// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chant_track_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChantTrackEntity {

 String get id; String get title; Duration? get duration;
/// Create a copy of ChantTrackEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChantTrackEntityCopyWith<ChantTrackEntity> get copyWith => _$ChantTrackEntityCopyWithImpl<ChantTrackEntity>(this as ChantTrackEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChantTrackEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChantTrackEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.duration, _this.duration) || other.duration == _this.duration));
}


@override
int get hashCode {
  final _this = this as ChantTrackEntity;
  return Object.hash(runtimeType,_this.id,_this.title,_this.duration);
}

@override
String toString() {
  final _this = this as ChantTrackEntity;
  return 'ChantTrackEntity(id: ${_this.id}, title: ${_this.title}, duration: ${_this.duration})';
}


}

/// @nodoc
abstract mixin class $ChantTrackEntityCopyWith<$Res>  {
  factory $ChantTrackEntityCopyWith(ChantTrackEntity value, $Res Function(ChantTrackEntity) _then) = _$ChantTrackEntityCopyWithImpl;
@useResult
$Res call({
 String id, String title, Duration? duration
});




}
/// @nodoc
class _$ChantTrackEntityCopyWithImpl<$Res>
    implements $ChantTrackEntityCopyWith<$Res> {
  _$ChantTrackEntityCopyWithImpl(this._self, this._then);

  final ChantTrackEntity _self;
  final $Res Function(ChantTrackEntity) _then;

/// Create a copy of ChantTrackEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? duration = freezed,}) {
  return _then(ChantTrackEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChantTrackEntity].
extension ChantTrackEntityPatterns on ChantTrackEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChantTrackEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChantTrackEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChantTrackEntity value)  $default,){
final _that = this;
switch (_that) {
case _ChantTrackEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChantTrackEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ChantTrackEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  Duration? duration)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChantTrackEntity() when $default != null:
return $default(_that.id,_that.title,_that.duration);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  Duration? duration)  $default,) {final _that = this;
switch (_that) {
case _ChantTrackEntity():
return $default(_that.id,_that.title,_that.duration);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  Duration? duration)?  $default,) {final _that = this;
switch (_that) {
case _ChantTrackEntity() when $default != null:
return $default(_that.id,_that.title,_that.duration);case _:
  return null;

}
}

}

/// @nodoc


class _ChantTrackEntity implements ChantTrackEntity {
  const _ChantTrackEntity({required this.id, required this.title, this.duration});
  

@override final  String id;
@override final  String title;
@override final  Duration? duration;

/// Create a copy of ChantTrackEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChantTrackEntityCopyWith<_ChantTrackEntity> get copyWith => __$ChantTrackEntityCopyWithImpl<_ChantTrackEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChantTrackEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.duration, duration) || other.duration == duration));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,duration);
}

@override
String toString() {
    return 'ChantTrackEntity(id: $id, title: $title, duration: $duration)';
}


}

/// @nodoc
abstract mixin class _$ChantTrackEntityCopyWith<$Res> implements $ChantTrackEntityCopyWith<$Res> {
  factory _$ChantTrackEntityCopyWith(_ChantTrackEntity value, $Res Function(_ChantTrackEntity) _then) = __$ChantTrackEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, Duration? duration
});




}
/// @nodoc
class __$ChantTrackEntityCopyWithImpl<$Res>
    implements _$ChantTrackEntityCopyWith<$Res> {
  __$ChantTrackEntityCopyWithImpl(this._self, this._then);

  final _ChantTrackEntity _self;
  final $Res Function(_ChantTrackEntity) _then;

/// Create a copy of ChantTrackEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? duration = freezed,}) {
  return _then(_ChantTrackEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration?,
  ));
}


}

// dart format on
