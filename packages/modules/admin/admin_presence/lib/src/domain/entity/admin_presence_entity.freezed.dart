// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_presence_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminPresenceEntity {

 String get profileId; String get firstName; String get lastName; DateTime get startedAt; String? get locationName;
/// Create a copy of AdminPresenceEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminPresenceEntityCopyWith<AdminPresenceEntity> get copyWith => _$AdminPresenceEntityCopyWithImpl<AdminPresenceEntity>(this as AdminPresenceEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminPresenceEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminPresenceEntity&&(identical(other.profileId, _this.profileId) || other.profileId == _this.profileId)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.locationName, _this.locationName) || other.locationName == _this.locationName));
}


@override
int get hashCode {
  final _this = this as AdminPresenceEntity;
  return Object.hash(runtimeType,_this.profileId,_this.firstName,_this.lastName,_this.startedAt,_this.locationName);
}

@override
String toString() {
  final _this = this as AdminPresenceEntity;
  return 'AdminPresenceEntity(profileId: ${_this.profileId}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, startedAt: ${_this.startedAt}, locationName: ${_this.locationName})';
}


}

/// @nodoc
abstract mixin class $AdminPresenceEntityCopyWith<$Res>  {
  factory $AdminPresenceEntityCopyWith(AdminPresenceEntity value, $Res Function(AdminPresenceEntity) _then) = _$AdminPresenceEntityCopyWithImpl;
@useResult
$Res call({
 String profileId, String firstName, String lastName, DateTime startedAt, String? locationName
});




}
/// @nodoc
class _$AdminPresenceEntityCopyWithImpl<$Res>
    implements $AdminPresenceEntityCopyWith<$Res> {
  _$AdminPresenceEntityCopyWithImpl(this._self, this._then);

  final AdminPresenceEntity _self;
  final $Res Function(AdminPresenceEntity) _then;

/// Create a copy of AdminPresenceEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? profileId = null,Object? firstName = null,Object? lastName = null,Object? startedAt = null,Object? locationName = freezed,}) {
  return _then(AdminPresenceEntity(
profileId: null == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,locationName: freezed == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminPresenceEntity].
extension AdminPresenceEntityPatterns on AdminPresenceEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminPresenceEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminPresenceEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminPresenceEntity value)  $default,){
final _that = this;
switch (_that) {
case _AdminPresenceEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminPresenceEntity value)?  $default,){
final _that = this;
switch (_that) {
case _AdminPresenceEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String profileId,  String firstName,  String lastName,  DateTime startedAt,  String? locationName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminPresenceEntity() when $default != null:
return $default(_that.profileId,_that.firstName,_that.lastName,_that.startedAt,_that.locationName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String profileId,  String firstName,  String lastName,  DateTime startedAt,  String? locationName)  $default,) {final _that = this;
switch (_that) {
case _AdminPresenceEntity():
return $default(_that.profileId,_that.firstName,_that.lastName,_that.startedAt,_that.locationName);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String profileId,  String firstName,  String lastName,  DateTime startedAt,  String? locationName)?  $default,) {final _that = this;
switch (_that) {
case _AdminPresenceEntity() when $default != null:
return $default(_that.profileId,_that.firstName,_that.lastName,_that.startedAt,_that.locationName);case _:
  return null;

}
}

}

/// @nodoc


class _AdminPresenceEntity extends AdminPresenceEntity {
  const _AdminPresenceEntity({required this.profileId, this.firstName = '', this.lastName = '', required this.startedAt, this.locationName}): super._();
  

@override final  String profileId;
@override@JsonKey() final  String firstName;
@override@JsonKey() final  String lastName;
@override final  DateTime startedAt;
@override final  String? locationName;

/// Create a copy of AdminPresenceEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminPresenceEntityCopyWith<_AdminPresenceEntity> get copyWith => __$AdminPresenceEntityCopyWithImpl<_AdminPresenceEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminPresenceEntity&&(identical(other.profileId, profileId) || other.profileId == profileId)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.locationName, locationName) || other.locationName == locationName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,profileId,firstName,lastName,startedAt,locationName);
}

@override
String toString() {
    return 'AdminPresenceEntity(profileId: $profileId, firstName: $firstName, lastName: $lastName, startedAt: $startedAt, locationName: $locationName)';
}


}

/// @nodoc
abstract mixin class _$AdminPresenceEntityCopyWith<$Res> implements $AdminPresenceEntityCopyWith<$Res> {
  factory _$AdminPresenceEntityCopyWith(_AdminPresenceEntity value, $Res Function(_AdminPresenceEntity) _then) = __$AdminPresenceEntityCopyWithImpl;
@override @useResult
$Res call({
 String profileId, String firstName, String lastName, DateTime startedAt, String? locationName
});




}
/// @nodoc
class __$AdminPresenceEntityCopyWithImpl<$Res>
    implements _$AdminPresenceEntityCopyWith<$Res> {
  __$AdminPresenceEntityCopyWithImpl(this._self, this._then);

  final _AdminPresenceEntity _self;
  final $Res Function(_AdminPresenceEntity) _then;

/// Create a copy of AdminPresenceEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? profileId = null,Object? firstName = null,Object? lastName = null,Object? startedAt = null,Object? locationName = freezed,}) {
  return _then(_AdminPresenceEntity(
profileId: null == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,locationName: freezed == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
