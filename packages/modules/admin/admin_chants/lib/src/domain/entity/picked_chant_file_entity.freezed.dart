// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'picked_chant_file_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PickedChantFileEntity {

 String get path; String get name;
/// Create a copy of PickedChantFileEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PickedChantFileEntityCopyWith<PickedChantFileEntity> get copyWith => _$PickedChantFileEntityCopyWithImpl<PickedChantFileEntity>(this as PickedChantFileEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PickedChantFileEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PickedChantFileEntity&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.name, _this.name) || other.name == _this.name));
}


@override
int get hashCode {
  final _this = this as PickedChantFileEntity;
  return Object.hash(runtimeType,_this.path,_this.name);
}

@override
String toString() {
  final _this = this as PickedChantFileEntity;
  return 'PickedChantFileEntity(path: ${_this.path}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $PickedChantFileEntityCopyWith<$Res>  {
  factory $PickedChantFileEntityCopyWith(PickedChantFileEntity value, $Res Function(PickedChantFileEntity) _then) = _$PickedChantFileEntityCopyWithImpl;
@useResult
$Res call({
 String path, String name
});




}
/// @nodoc
class _$PickedChantFileEntityCopyWithImpl<$Res>
    implements $PickedChantFileEntityCopyWith<$Res> {
  _$PickedChantFileEntityCopyWithImpl(this._self, this._then);

  final PickedChantFileEntity _self;
  final $Res Function(PickedChantFileEntity) _then;

/// Create a copy of PickedChantFileEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? name = null,}) {
  return _then(PickedChantFileEntity(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PickedChantFileEntity].
extension PickedChantFileEntityPatterns on PickedChantFileEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PickedChantFileEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PickedChantFileEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PickedChantFileEntity value)  $default,){
final _that = this;
switch (_that) {
case _PickedChantFileEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PickedChantFileEntity value)?  $default,){
final _that = this;
switch (_that) {
case _PickedChantFileEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String path,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PickedChantFileEntity() when $default != null:
return $default(_that.path,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String path,  String name)  $default,) {final _that = this;
switch (_that) {
case _PickedChantFileEntity():
return $default(_that.path,_that.name);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String path,  String name)?  $default,) {final _that = this;
switch (_that) {
case _PickedChantFileEntity() when $default != null:
return $default(_that.path,_that.name);case _:
  return null;

}
}

}

/// @nodoc


class _PickedChantFileEntity implements PickedChantFileEntity {
  const _PickedChantFileEntity({required this.path, required this.name});
  

@override final  String path;
@override final  String name;

/// Create a copy of PickedChantFileEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PickedChantFileEntityCopyWith<_PickedChantFileEntity> get copyWith => __$PickedChantFileEntityCopyWithImpl<_PickedChantFileEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PickedChantFileEntity&&(identical(other.path, path) || other.path == path)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode {
    return Object.hash(runtimeType,path,name);
}

@override
String toString() {
    return 'PickedChantFileEntity(path: $path, name: $name)';
}


}

/// @nodoc
abstract mixin class _$PickedChantFileEntityCopyWith<$Res> implements $PickedChantFileEntityCopyWith<$Res> {
  factory _$PickedChantFileEntityCopyWith(_PickedChantFileEntity value, $Res Function(_PickedChantFileEntity) _then) = __$PickedChantFileEntityCopyWithImpl;
@override @useResult
$Res call({
 String path, String name
});




}
/// @nodoc
class __$PickedChantFileEntityCopyWithImpl<$Res>
    implements _$PickedChantFileEntityCopyWith<$Res> {
  __$PickedChantFileEntityCopyWithImpl(this._self, this._then);

  final _PickedChantFileEntity _self;
  final $Res Function(_PickedChantFileEntity) _then;

/// Create a copy of PickedChantFileEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? name = null,}) {
  return _then(_PickedChantFileEntity(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
