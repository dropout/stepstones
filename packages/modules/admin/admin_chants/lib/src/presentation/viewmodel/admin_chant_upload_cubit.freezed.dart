// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_chant_upload_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminChantUploadState {

 Map<ChantAssetType, PickedChantFileEntity> get files; AdminChantUploadStatus get status; ChantFailureReason? get failureReason; bool get failed;
/// Create a copy of AdminChantUploadState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminChantUploadStateCopyWith<AdminChantUploadState> get copyWith => _$AdminChantUploadStateCopyWithImpl<AdminChantUploadState>(this as AdminChantUploadState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminChantUploadState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminChantUploadState&&const DeepCollectionEquality().equals(other.files, _this.files)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.failureReason, _this.failureReason) || other.failureReason == _this.failureReason)&&(identical(other.failed, _this.failed) || other.failed == _this.failed));
}


@override
int get hashCode {
  final _this = this as AdminChantUploadState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.files),_this.status,_this.failureReason,_this.failed);
}

@override
String toString() {
  final _this = this as AdminChantUploadState;
  return 'AdminChantUploadState(files: ${_this.files}, status: ${_this.status}, failureReason: ${_this.failureReason}, failed: ${_this.failed})';
}


}

/// @nodoc
abstract mixin class $AdminChantUploadStateCopyWith<$Res>  {
  factory $AdminChantUploadStateCopyWith(AdminChantUploadState value, $Res Function(AdminChantUploadState) _then) = _$AdminChantUploadStateCopyWithImpl;
@useResult
$Res call({
 Map<ChantAssetType, PickedChantFileEntity> files, AdminChantUploadStatus status, ChantFailureReason? failureReason, bool failed
});




}
/// @nodoc
class _$AdminChantUploadStateCopyWithImpl<$Res>
    implements $AdminChantUploadStateCopyWith<$Res> {
  _$AdminChantUploadStateCopyWithImpl(this._self, this._then);

  final AdminChantUploadState _self;
  final $Res Function(AdminChantUploadState) _then;

/// Create a copy of AdminChantUploadState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? files = null,Object? status = null,Object? failureReason = freezed,Object? failed = null,}) {
  return _then(AdminChantUploadState(
files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as Map<ChantAssetType, PickedChantFileEntity>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AdminChantUploadStatus,failureReason: freezed == failureReason ? _self.failureReason : failureReason // ignore: cast_nullable_to_non_nullable
as ChantFailureReason?,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminChantUploadState].
extension AdminChantUploadStatePatterns on AdminChantUploadState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminChantUploadState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminChantUploadState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminChantUploadState value)  $default,){
final _that = this;
switch (_that) {
case _AdminChantUploadState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminChantUploadState value)?  $default,){
final _that = this;
switch (_that) {
case _AdminChantUploadState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<ChantAssetType, PickedChantFileEntity> files,  AdminChantUploadStatus status,  ChantFailureReason? failureReason,  bool failed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminChantUploadState() when $default != null:
return $default(_that.files,_that.status,_that.failureReason,_that.failed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<ChantAssetType, PickedChantFileEntity> files,  AdminChantUploadStatus status,  ChantFailureReason? failureReason,  bool failed)  $default,) {final _that = this;
switch (_that) {
case _AdminChantUploadState():
return $default(_that.files,_that.status,_that.failureReason,_that.failed);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<ChantAssetType, PickedChantFileEntity> files,  AdminChantUploadStatus status,  ChantFailureReason? failureReason,  bool failed)?  $default,) {final _that = this;
switch (_that) {
case _AdminChantUploadState() when $default != null:
return $default(_that.files,_that.status,_that.failureReason,_that.failed);case _:
  return null;

}
}

}

/// @nodoc


class _AdminChantUploadState extends AdminChantUploadState {
  const _AdminChantUploadState({ Map<ChantAssetType, PickedChantFileEntity> files = const {}, this.status = AdminChantUploadStatus.editing, this.failureReason, this.failed = false}): _files = files,super._();
  

 final  Map<ChantAssetType, PickedChantFileEntity> _files;
@override@JsonKey() Map<ChantAssetType, PickedChantFileEntity> get files {
  if (_files is EqualUnmodifiableMapView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_files);
}

@override@JsonKey() final  AdminChantUploadStatus status;
@override final  ChantFailureReason? failureReason;
@override@JsonKey() final  bool failed;

/// Create a copy of AdminChantUploadState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminChantUploadStateCopyWith<_AdminChantUploadState> get copyWith => __$AdminChantUploadStateCopyWithImpl<_AdminChantUploadState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminChantUploadState&&const DeepCollectionEquality().equals(other.files, _files)&&(identical(other.status, status) || other.status == status)&&(identical(other.failureReason, failureReason) || other.failureReason == failureReason)&&(identical(other.failed, failed) || other.failed == failed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_files),status,failureReason,failed);
}

@override
String toString() {
    return 'AdminChantUploadState(files: $files, status: $status, failureReason: $failureReason, failed: $failed)';
}


}

/// @nodoc
abstract mixin class _$AdminChantUploadStateCopyWith<$Res> implements $AdminChantUploadStateCopyWith<$Res> {
  factory _$AdminChantUploadStateCopyWith(_AdminChantUploadState value, $Res Function(_AdminChantUploadState) _then) = __$AdminChantUploadStateCopyWithImpl;
@override @useResult
$Res call({
 Map<ChantAssetType, PickedChantFileEntity> files, AdminChantUploadStatus status, ChantFailureReason? failureReason, bool failed
});




}
/// @nodoc
class __$AdminChantUploadStateCopyWithImpl<$Res>
    implements _$AdminChantUploadStateCopyWith<$Res> {
  __$AdminChantUploadStateCopyWithImpl(this._self, this._then);

  final _AdminChantUploadState _self;
  final $Res Function(_AdminChantUploadState) _then;

/// Create a copy of AdminChantUploadState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? files = null,Object? status = null,Object? failureReason = freezed,Object? failed = null,}) {
  return _then(_AdminChantUploadState(
files: null == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as Map<ChantAssetType, PickedChantFileEntity>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AdminChantUploadStatus,failureReason: freezed == failureReason ? _self.failureReason : failureReason // ignore: cast_nullable_to_non_nullable
as ChantFailureReason?,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
