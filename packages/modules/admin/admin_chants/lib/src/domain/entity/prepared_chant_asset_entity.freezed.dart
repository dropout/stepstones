// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'prepared_chant_asset_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PreparedChantAssetEntity {

 ChantAssetType get type; Uint8List get bytes; String get sha256; Duration? get length; String? get blurHash;
/// Create a copy of PreparedChantAssetEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PreparedChantAssetEntityCopyWith<PreparedChantAssetEntity> get copyWith => _$PreparedChantAssetEntityCopyWithImpl<PreparedChantAssetEntity>(this as PreparedChantAssetEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PreparedChantAssetEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PreparedChantAssetEntity&&(identical(other.type, _this.type) || other.type == _this.type)&&const DeepCollectionEquality().equals(other.bytes, _this.bytes)&&(identical(other.sha256, _this.sha256) || other.sha256 == _this.sha256)&&(identical(other.length, _this.length) || other.length == _this.length)&&(identical(other.blurHash, _this.blurHash) || other.blurHash == _this.blurHash));
}


@override
int get hashCode {
  final _this = this as PreparedChantAssetEntity;
  return Object.hash(runtimeType,_this.type,const DeepCollectionEquality().hash(_this.bytes),_this.sha256,_this.length,_this.blurHash);
}

@override
String toString() {
  final _this = this as PreparedChantAssetEntity;
  return 'PreparedChantAssetEntity(type: ${_this.type}, bytes: ${_this.bytes}, sha256: ${_this.sha256}, length: ${_this.length}, blurHash: ${_this.blurHash})';
}


}

/// @nodoc
abstract mixin class $PreparedChantAssetEntityCopyWith<$Res>  {
  factory $PreparedChantAssetEntityCopyWith(PreparedChantAssetEntity value, $Res Function(PreparedChantAssetEntity) _then) = _$PreparedChantAssetEntityCopyWithImpl;
@useResult
$Res call({
 ChantAssetType type, Uint8List bytes, String sha256, Duration? length, String? blurHash
});




}
/// @nodoc
class _$PreparedChantAssetEntityCopyWithImpl<$Res>
    implements $PreparedChantAssetEntityCopyWith<$Res> {
  _$PreparedChantAssetEntityCopyWithImpl(this._self, this._then);

  final PreparedChantAssetEntity _self;
  final $Res Function(PreparedChantAssetEntity) _then;

/// Create a copy of PreparedChantAssetEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? bytes = null,Object? sha256 = null,Object? length = freezed,Object? blurHash = freezed,}) {
  return _then(PreparedChantAssetEntity(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ChantAssetType,bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as Uint8List,sha256: null == sha256 ? _self.sha256 : sha256 // ignore: cast_nullable_to_non_nullable
as String,length: freezed == length ? _self.length : length // ignore: cast_nullable_to_non_nullable
as Duration?,blurHash: freezed == blurHash ? _self.blurHash : blurHash // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PreparedChantAssetEntity].
extension PreparedChantAssetEntityPatterns on PreparedChantAssetEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PreparedChantAssetEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PreparedChantAssetEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PreparedChantAssetEntity value)  $default,){
final _that = this;
switch (_that) {
case _PreparedChantAssetEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PreparedChantAssetEntity value)?  $default,){
final _that = this;
switch (_that) {
case _PreparedChantAssetEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ChantAssetType type,  Uint8List bytes,  String sha256,  Duration? length,  String? blurHash)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PreparedChantAssetEntity() when $default != null:
return $default(_that.type,_that.bytes,_that.sha256,_that.length,_that.blurHash);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ChantAssetType type,  Uint8List bytes,  String sha256,  Duration? length,  String? blurHash)  $default,) {final _that = this;
switch (_that) {
case _PreparedChantAssetEntity():
return $default(_that.type,_that.bytes,_that.sha256,_that.length,_that.blurHash);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ChantAssetType type,  Uint8List bytes,  String sha256,  Duration? length,  String? blurHash)?  $default,) {final _that = this;
switch (_that) {
case _PreparedChantAssetEntity() when $default != null:
return $default(_that.type,_that.bytes,_that.sha256,_that.length,_that.blurHash);case _:
  return null;

}
}

}

/// @nodoc


class _PreparedChantAssetEntity implements PreparedChantAssetEntity {
  const _PreparedChantAssetEntity({required this.type, required this.bytes, required this.sha256, this.length, this.blurHash});
  

@override final  ChantAssetType type;
@override final  Uint8List bytes;
@override final  String sha256;
@override final  Duration? length;
@override final  String? blurHash;

/// Create a copy of PreparedChantAssetEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PreparedChantAssetEntityCopyWith<_PreparedChantAssetEntity> get copyWith => __$PreparedChantAssetEntityCopyWithImpl<_PreparedChantAssetEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PreparedChantAssetEntity&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.bytes, bytes)&&(identical(other.sha256, sha256) || other.sha256 == sha256)&&(identical(other.length, length) || other.length == length)&&(identical(other.blurHash, blurHash) || other.blurHash == blurHash));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type,const DeepCollectionEquality().hash(bytes),sha256,length,blurHash);
}

@override
String toString() {
    return 'PreparedChantAssetEntity(type: $type, bytes: $bytes, sha256: $sha256, length: $length, blurHash: $blurHash)';
}


}

/// @nodoc
abstract mixin class _$PreparedChantAssetEntityCopyWith<$Res> implements $PreparedChantAssetEntityCopyWith<$Res> {
  factory _$PreparedChantAssetEntityCopyWith(_PreparedChantAssetEntity value, $Res Function(_PreparedChantAssetEntity) _then) = __$PreparedChantAssetEntityCopyWithImpl;
@override @useResult
$Res call({
 ChantAssetType type, Uint8List bytes, String sha256, Duration? length, String? blurHash
});




}
/// @nodoc
class __$PreparedChantAssetEntityCopyWithImpl<$Res>
    implements _$PreparedChantAssetEntityCopyWith<$Res> {
  __$PreparedChantAssetEntityCopyWithImpl(this._self, this._then);

  final _PreparedChantAssetEntity _self;
  final $Res Function(_PreparedChantAssetEntity) _then;

/// Create a copy of PreparedChantAssetEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? bytes = null,Object? sha256 = null,Object? length = freezed,Object? blurHash = freezed,}) {
  return _then(_PreparedChantAssetEntity(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ChantAssetType,bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as Uint8List,sha256: null == sha256 ? _self.sha256 : sha256 // ignore: cast_nullable_to_non_nullable
as String,length: freezed == length ? _self.length : length // ignore: cast_nullable_to_non_nullable
as Duration?,blurHash: freezed == blurHash ? _self.blurHash : blurHash // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
