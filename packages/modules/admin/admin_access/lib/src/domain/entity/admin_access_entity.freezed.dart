// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_access_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminAccessEntity {

 AdminAccessStatus get status; String? get userId; String? get email;
/// Create a copy of AdminAccessEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminAccessEntityCopyWith<AdminAccessEntity> get copyWith => _$AdminAccessEntityCopyWithImpl<AdminAccessEntity>(this as AdminAccessEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminAccessEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminAccessEntity&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.email, _this.email) || other.email == _this.email));
}


@override
int get hashCode {
  final _this = this as AdminAccessEntity;
  return Object.hash(runtimeType,_this.status,_this.userId,_this.email);
}

@override
String toString() {
  final _this = this as AdminAccessEntity;
  return 'AdminAccessEntity(status: ${_this.status}, userId: ${_this.userId}, email: ${_this.email})';
}


}

/// @nodoc
abstract mixin class $AdminAccessEntityCopyWith<$Res>  {
  factory $AdminAccessEntityCopyWith(AdminAccessEntity value, $Res Function(AdminAccessEntity) _then) = _$AdminAccessEntityCopyWithImpl;
@useResult
$Res call({
 AdminAccessStatus status, String? userId, String? email
});




}
/// @nodoc
class _$AdminAccessEntityCopyWithImpl<$Res>
    implements $AdminAccessEntityCopyWith<$Res> {
  _$AdminAccessEntityCopyWithImpl(this._self, this._then);

  final AdminAccessEntity _self;
  final $Res Function(AdminAccessEntity) _then;

/// Create a copy of AdminAccessEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? userId = freezed,Object? email = freezed,}) {
  return _then(AdminAccessEntity(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AdminAccessStatus,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminAccessEntity].
extension AdminAccessEntityPatterns on AdminAccessEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminAccessEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminAccessEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminAccessEntity value)  $default,){
final _that = this;
switch (_that) {
case _AdminAccessEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminAccessEntity value)?  $default,){
final _that = this;
switch (_that) {
case _AdminAccessEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AdminAccessStatus status,  String? userId,  String? email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminAccessEntity() when $default != null:
return $default(_that.status,_that.userId,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AdminAccessStatus status,  String? userId,  String? email)  $default,) {final _that = this;
switch (_that) {
case _AdminAccessEntity():
return $default(_that.status,_that.userId,_that.email);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AdminAccessStatus status,  String? userId,  String? email)?  $default,) {final _that = this;
switch (_that) {
case _AdminAccessEntity() when $default != null:
return $default(_that.status,_that.userId,_that.email);case _:
  return null;

}
}

}

/// @nodoc


class _AdminAccessEntity implements AdminAccessEntity {
  const _AdminAccessEntity({required this.status, this.userId, this.email});
  

@override final  AdminAccessStatus status;
@override final  String? userId;
@override final  String? email;

/// Create a copy of AdminAccessEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminAccessEntityCopyWith<_AdminAccessEntity> get copyWith => __$AdminAccessEntityCopyWithImpl<_AdminAccessEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminAccessEntity&&(identical(other.status, status) || other.status == status)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,userId,email);
}

@override
String toString() {
    return 'AdminAccessEntity(status: $status, userId: $userId, email: $email)';
}


}

/// @nodoc
abstract mixin class _$AdminAccessEntityCopyWith<$Res> implements $AdminAccessEntityCopyWith<$Res> {
  factory _$AdminAccessEntityCopyWith(_AdminAccessEntity value, $Res Function(_AdminAccessEntity) _then) = __$AdminAccessEntityCopyWithImpl;
@override @useResult
$Res call({
 AdminAccessStatus status, String? userId, String? email
});




}
/// @nodoc
class __$AdminAccessEntityCopyWithImpl<$Res>
    implements _$AdminAccessEntityCopyWith<$Res> {
  __$AdminAccessEntityCopyWithImpl(this._self, this._then);

  final _AdminAccessEntity _self;
  final $Res Function(_AdminAccessEntity) _then;

/// Create a copy of AdminAccessEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? userId = freezed,Object? email = freezed,}) {
  return _then(_AdminAccessEntity(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AdminAccessStatus,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
