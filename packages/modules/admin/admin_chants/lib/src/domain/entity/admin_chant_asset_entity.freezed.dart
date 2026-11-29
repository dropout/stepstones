// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_chant_asset_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminChantAssetEntity {

 int get version; String get sha256; int get bytes;
/// Create a copy of AdminChantAssetEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminChantAssetEntityCopyWith<AdminChantAssetEntity> get copyWith => _$AdminChantAssetEntityCopyWithImpl<AdminChantAssetEntity>(this as AdminChantAssetEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminChantAssetEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminChantAssetEntity&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.sha256, _this.sha256) || other.sha256 == _this.sha256)&&(identical(other.bytes, _this.bytes) || other.bytes == _this.bytes));
}


@override
int get hashCode {
  final _this = this as AdminChantAssetEntity;
  return Object.hash(runtimeType,_this.version,_this.sha256,_this.bytes);
}

@override
String toString() {
  final _this = this as AdminChantAssetEntity;
  return 'AdminChantAssetEntity(version: ${_this.version}, sha256: ${_this.sha256}, bytes: ${_this.bytes})';
}


}

/// @nodoc
abstract mixin class $AdminChantAssetEntityCopyWith<$Res>  {
  factory $AdminChantAssetEntityCopyWith(AdminChantAssetEntity value, $Res Function(AdminChantAssetEntity) _then) = _$AdminChantAssetEntityCopyWithImpl;
@useResult
$Res call({
 int version, String sha256, int bytes
});




}
/// @nodoc
class _$AdminChantAssetEntityCopyWithImpl<$Res>
    implements $AdminChantAssetEntityCopyWith<$Res> {
  _$AdminChantAssetEntityCopyWithImpl(this._self, this._then);

  final AdminChantAssetEntity _self;
  final $Res Function(AdminChantAssetEntity) _then;

/// Create a copy of AdminChantAssetEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = null,Object? sha256 = null,Object? bytes = null,}) {
  return _then(AdminChantAssetEntity(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,sha256: null == sha256 ? _self.sha256 : sha256 // ignore: cast_nullable_to_non_nullable
as String,bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminChantAssetEntity].
extension AdminChantAssetEntityPatterns on AdminChantAssetEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminChantAssetEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminChantAssetEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminChantAssetEntity value)  $default,){
final _that = this;
switch (_that) {
case _AdminChantAssetEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminChantAssetEntity value)?  $default,){
final _that = this;
switch (_that) {
case _AdminChantAssetEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int version,  String sha256,  int bytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminChantAssetEntity() when $default != null:
return $default(_that.version,_that.sha256,_that.bytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int version,  String sha256,  int bytes)  $default,) {final _that = this;
switch (_that) {
case _AdminChantAssetEntity():
return $default(_that.version,_that.sha256,_that.bytes);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int version,  String sha256,  int bytes)?  $default,) {final _that = this;
switch (_that) {
case _AdminChantAssetEntity() when $default != null:
return $default(_that.version,_that.sha256,_that.bytes);case _:
  return null;

}
}

}

/// @nodoc


class _AdminChantAssetEntity implements AdminChantAssetEntity {
  const _AdminChantAssetEntity({this.version = 0, this.sha256 = '', this.bytes = 0});
  

@override@JsonKey() final  int version;
@override@JsonKey() final  String sha256;
@override@JsonKey() final  int bytes;

/// Create a copy of AdminChantAssetEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminChantAssetEntityCopyWith<_AdminChantAssetEntity> get copyWith => __$AdminChantAssetEntityCopyWithImpl<_AdminChantAssetEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminChantAssetEntity&&(identical(other.version, version) || other.version == version)&&(identical(other.sha256, sha256) || other.sha256 == sha256)&&(identical(other.bytes, bytes) || other.bytes == bytes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,version,sha256,bytes);
}

@override
String toString() {
    return 'AdminChantAssetEntity(version: $version, sha256: $sha256, bytes: $bytes)';
}


}

/// @nodoc
abstract mixin class _$AdminChantAssetEntityCopyWith<$Res> implements $AdminChantAssetEntityCopyWith<$Res> {
  factory _$AdminChantAssetEntityCopyWith(_AdminChantAssetEntity value, $Res Function(_AdminChantAssetEntity) _then) = __$AdminChantAssetEntityCopyWithImpl;
@override @useResult
$Res call({
 int version, String sha256, int bytes
});




}
/// @nodoc
class __$AdminChantAssetEntityCopyWithImpl<$Res>
    implements _$AdminChantAssetEntityCopyWith<$Res> {
  __$AdminChantAssetEntityCopyWithImpl(this._self, this._then);

  final _AdminChantAssetEntity _self;
  final $Res Function(_AdminChantAssetEntity) _then;

/// Create a copy of AdminChantAssetEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = null,Object? sha256 = null,Object? bytes = null,}) {
  return _then(_AdminChantAssetEntity(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,sha256: null == sha256 ? _self.sha256 : sha256 // ignore: cast_nullable_to_non_nullable
as String,bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
