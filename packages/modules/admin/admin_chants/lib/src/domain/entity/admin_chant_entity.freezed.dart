// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_chant_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminChantEntity {

 String get id; String get name; int get order; Duration get length; int get playCount; String? get blurHash; AdminChantAssetEntity get audio; AdminChantAssetEntity get lyrics; AdminChantAssetEntity get cover; DateTime? get assetsUpdatedAt; bool get isLoadableByMobileApp;
/// Create a copy of AdminChantEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminChantEntityCopyWith<AdminChantEntity> get copyWith => _$AdminChantEntityCopyWithImpl<AdminChantEntity>(this as AdminChantEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminChantEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminChantEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.length, _this.length) || other.length == _this.length)&&(identical(other.playCount, _this.playCount) || other.playCount == _this.playCount)&&(identical(other.blurHash, _this.blurHash) || other.blurHash == _this.blurHash)&&(identical(other.audio, _this.audio) || other.audio == _this.audio)&&(identical(other.lyrics, _this.lyrics) || other.lyrics == _this.lyrics)&&(identical(other.cover, _this.cover) || other.cover == _this.cover)&&(identical(other.assetsUpdatedAt, _this.assetsUpdatedAt) || other.assetsUpdatedAt == _this.assetsUpdatedAt)&&(identical(other.isLoadableByMobileApp, _this.isLoadableByMobileApp) || other.isLoadableByMobileApp == _this.isLoadableByMobileApp));
}


@override
int get hashCode {
  final _this = this as AdminChantEntity;
  return Object.hash(runtimeType,_this.id,_this.name,_this.order,_this.length,_this.playCount,_this.blurHash,_this.audio,_this.lyrics,_this.cover,_this.assetsUpdatedAt,_this.isLoadableByMobileApp);
}

@override
String toString() {
  final _this = this as AdminChantEntity;
  return 'AdminChantEntity(id: ${_this.id}, name: ${_this.name}, order: ${_this.order}, length: ${_this.length}, playCount: ${_this.playCount}, blurHash: ${_this.blurHash}, audio: ${_this.audio}, lyrics: ${_this.lyrics}, cover: ${_this.cover}, assetsUpdatedAt: ${_this.assetsUpdatedAt}, isLoadableByMobileApp: ${_this.isLoadableByMobileApp})';
}


}

/// @nodoc
abstract mixin class $AdminChantEntityCopyWith<$Res>  {
  factory $AdminChantEntityCopyWith(AdminChantEntity value, $Res Function(AdminChantEntity) _then) = _$AdminChantEntityCopyWithImpl;
@useResult
$Res call({
 String id, String name, int order, Duration length, int playCount, String? blurHash, AdminChantAssetEntity audio, AdminChantAssetEntity lyrics, AdminChantAssetEntity cover, DateTime? assetsUpdatedAt, bool isLoadableByMobileApp
});


$AdminChantAssetEntityCopyWith<$Res> get audio;$AdminChantAssetEntityCopyWith<$Res> get lyrics;$AdminChantAssetEntityCopyWith<$Res> get cover;

}
/// @nodoc
class _$AdminChantEntityCopyWithImpl<$Res>
    implements $AdminChantEntityCopyWith<$Res> {
  _$AdminChantEntityCopyWithImpl(this._self, this._then);

  final AdminChantEntity _self;
  final $Res Function(AdminChantEntity) _then;

/// Create a copy of AdminChantEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? order = null,Object? length = null,Object? playCount = null,Object? blurHash = freezed,Object? audio = null,Object? lyrics = null,Object? cover = null,Object? assetsUpdatedAt = freezed,Object? isLoadableByMobileApp = null,}) {
  return _then(AdminChantEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,length: null == length ? _self.length : length // ignore: cast_nullable_to_non_nullable
as Duration,playCount: null == playCount ? _self.playCount : playCount // ignore: cast_nullable_to_non_nullable
as int,blurHash: freezed == blurHash ? _self.blurHash : blurHash // ignore: cast_nullable_to_non_nullable
as String?,audio: null == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as AdminChantAssetEntity,lyrics: null == lyrics ? _self.lyrics : lyrics // ignore: cast_nullable_to_non_nullable
as AdminChantAssetEntity,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as AdminChantAssetEntity,assetsUpdatedAt: freezed == assetsUpdatedAt ? _self.assetsUpdatedAt : assetsUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isLoadableByMobileApp: null == isLoadableByMobileApp ? _self.isLoadableByMobileApp : isLoadableByMobileApp // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of AdminChantEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdminChantAssetEntityCopyWith<$Res> get audio {
  
  return $AdminChantAssetEntityCopyWith<$Res>(_self.audio, (value) {
    return _then(_self.copyWith(audio: value));
  });
}/// Create a copy of AdminChantEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdminChantAssetEntityCopyWith<$Res> get lyrics {
  
  return $AdminChantAssetEntityCopyWith<$Res>(_self.lyrics, (value) {
    return _then(_self.copyWith(lyrics: value));
  });
}/// Create a copy of AdminChantEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdminChantAssetEntityCopyWith<$Res> get cover {
  
  return $AdminChantAssetEntityCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// Adds pattern-matching-related methods to [AdminChantEntity].
extension AdminChantEntityPatterns on AdminChantEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminChantEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminChantEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminChantEntity value)  $default,){
final _that = this;
switch (_that) {
case _AdminChantEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminChantEntity value)?  $default,){
final _that = this;
switch (_that) {
case _AdminChantEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int order,  Duration length,  int playCount,  String? blurHash,  AdminChantAssetEntity audio,  AdminChantAssetEntity lyrics,  AdminChantAssetEntity cover,  DateTime? assetsUpdatedAt,  bool isLoadableByMobileApp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminChantEntity() when $default != null:
return $default(_that.id,_that.name,_that.order,_that.length,_that.playCount,_that.blurHash,_that.audio,_that.lyrics,_that.cover,_that.assetsUpdatedAt,_that.isLoadableByMobileApp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int order,  Duration length,  int playCount,  String? blurHash,  AdminChantAssetEntity audio,  AdminChantAssetEntity lyrics,  AdminChantAssetEntity cover,  DateTime? assetsUpdatedAt,  bool isLoadableByMobileApp)  $default,) {final _that = this;
switch (_that) {
case _AdminChantEntity():
return $default(_that.id,_that.name,_that.order,_that.length,_that.playCount,_that.blurHash,_that.audio,_that.lyrics,_that.cover,_that.assetsUpdatedAt,_that.isLoadableByMobileApp);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int order,  Duration length,  int playCount,  String? blurHash,  AdminChantAssetEntity audio,  AdminChantAssetEntity lyrics,  AdminChantAssetEntity cover,  DateTime? assetsUpdatedAt,  bool isLoadableByMobileApp)?  $default,) {final _that = this;
switch (_that) {
case _AdminChantEntity() when $default != null:
return $default(_that.id,_that.name,_that.order,_that.length,_that.playCount,_that.blurHash,_that.audio,_that.lyrics,_that.cover,_that.assetsUpdatedAt,_that.isLoadableByMobileApp);case _:
  return null;

}
}

}

/// @nodoc


class _AdminChantEntity extends AdminChantEntity {
  const _AdminChantEntity({required this.id, required this.name, this.order = 0, this.length = Duration.zero, this.playCount = 0, this.blurHash, this.audio = const AdminChantAssetEntity(), this.lyrics = const AdminChantAssetEntity(), this.cover = const AdminChantAssetEntity(), this.assetsUpdatedAt, this.isLoadableByMobileApp = true}): super._();
  

@override final  String id;
@override final  String name;
@override@JsonKey() final  int order;
@override@JsonKey() final  Duration length;
@override@JsonKey() final  int playCount;
@override final  String? blurHash;
@override@JsonKey() final  AdminChantAssetEntity audio;
@override@JsonKey() final  AdminChantAssetEntity lyrics;
@override@JsonKey() final  AdminChantAssetEntity cover;
@override final  DateTime? assetsUpdatedAt;
@override@JsonKey() final  bool isLoadableByMobileApp;

/// Create a copy of AdminChantEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminChantEntityCopyWith<_AdminChantEntity> get copyWith => __$AdminChantEntityCopyWithImpl<_AdminChantEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminChantEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.order, order) || other.order == order)&&(identical(other.length, length) || other.length == length)&&(identical(other.playCount, playCount) || other.playCount == playCount)&&(identical(other.blurHash, blurHash) || other.blurHash == blurHash)&&(identical(other.audio, audio) || other.audio == audio)&&(identical(other.lyrics, lyrics) || other.lyrics == lyrics)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.assetsUpdatedAt, assetsUpdatedAt) || other.assetsUpdatedAt == assetsUpdatedAt)&&(identical(other.isLoadableByMobileApp, isLoadableByMobileApp) || other.isLoadableByMobileApp == isLoadableByMobileApp));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,order,length,playCount,blurHash,audio,lyrics,cover,assetsUpdatedAt,isLoadableByMobileApp);
}

@override
String toString() {
    return 'AdminChantEntity(id: $id, name: $name, order: $order, length: $length, playCount: $playCount, blurHash: $blurHash, audio: $audio, lyrics: $lyrics, cover: $cover, assetsUpdatedAt: $assetsUpdatedAt, isLoadableByMobileApp: $isLoadableByMobileApp)';
}


}

/// @nodoc
abstract mixin class _$AdminChantEntityCopyWith<$Res> implements $AdminChantEntityCopyWith<$Res> {
  factory _$AdminChantEntityCopyWith(_AdminChantEntity value, $Res Function(_AdminChantEntity) _then) = __$AdminChantEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int order, Duration length, int playCount, String? blurHash, AdminChantAssetEntity audio, AdminChantAssetEntity lyrics, AdminChantAssetEntity cover, DateTime? assetsUpdatedAt, bool isLoadableByMobileApp
});


@override $AdminChantAssetEntityCopyWith<$Res> get audio;@override $AdminChantAssetEntityCopyWith<$Res> get lyrics;@override $AdminChantAssetEntityCopyWith<$Res> get cover;

}
/// @nodoc
class __$AdminChantEntityCopyWithImpl<$Res>
    implements _$AdminChantEntityCopyWith<$Res> {
  __$AdminChantEntityCopyWithImpl(this._self, this._then);

  final _AdminChantEntity _self;
  final $Res Function(_AdminChantEntity) _then;

/// Create a copy of AdminChantEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? order = null,Object? length = null,Object? playCount = null,Object? blurHash = freezed,Object? audio = null,Object? lyrics = null,Object? cover = null,Object? assetsUpdatedAt = freezed,Object? isLoadableByMobileApp = null,}) {
  return _then(_AdminChantEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,length: null == length ? _self.length : length // ignore: cast_nullable_to_non_nullable
as Duration,playCount: null == playCount ? _self.playCount : playCount // ignore: cast_nullable_to_non_nullable
as int,blurHash: freezed == blurHash ? _self.blurHash : blurHash // ignore: cast_nullable_to_non_nullable
as String?,audio: null == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as AdminChantAssetEntity,lyrics: null == lyrics ? _self.lyrics : lyrics // ignore: cast_nullable_to_non_nullable
as AdminChantAssetEntity,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as AdminChantAssetEntity,assetsUpdatedAt: freezed == assetsUpdatedAt ? _self.assetsUpdatedAt : assetsUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isLoadableByMobileApp: null == isLoadableByMobileApp ? _self.isLoadableByMobileApp : isLoadableByMobileApp // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of AdminChantEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdminChantAssetEntityCopyWith<$Res> get audio {
  
  return $AdminChantAssetEntityCopyWith<$Res>(_self.audio, (value) {
    return _then(_self.copyWith(audio: value));
  });
}/// Create a copy of AdminChantEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdminChantAssetEntityCopyWith<$Res> get lyrics {
  
  return $AdminChantAssetEntityCopyWith<$Res>(_self.lyrics, (value) {
    return _then(_self.copyWith(lyrics: value));
  });
}/// Create a copy of AdminChantEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdminChantAssetEntityCopyWith<$Res> get cover {
  
  return $AdminChantAssetEntityCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}

// dart format on
