// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_presence_location_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminPresenceLocationEntity {

 String? get name; int get count;
/// Create a copy of AdminPresenceLocationEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminPresenceLocationEntityCopyWith<AdminPresenceLocationEntity> get copyWith => _$AdminPresenceLocationEntityCopyWithImpl<AdminPresenceLocationEntity>(this as AdminPresenceLocationEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminPresenceLocationEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminPresenceLocationEntity&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.count, _this.count) || other.count == _this.count));
}


@override
int get hashCode {
  final _this = this as AdminPresenceLocationEntity;
  return Object.hash(runtimeType,_this.name,_this.count);
}

@override
String toString() {
  final _this = this as AdminPresenceLocationEntity;
  return 'AdminPresenceLocationEntity(name: ${_this.name}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $AdminPresenceLocationEntityCopyWith<$Res>  {
  factory $AdminPresenceLocationEntityCopyWith(AdminPresenceLocationEntity value, $Res Function(AdminPresenceLocationEntity) _then) = _$AdminPresenceLocationEntityCopyWithImpl;
@useResult
$Res call({
 String? name, int count
});




}
/// @nodoc
class _$AdminPresenceLocationEntityCopyWithImpl<$Res>
    implements $AdminPresenceLocationEntityCopyWith<$Res> {
  _$AdminPresenceLocationEntityCopyWithImpl(this._self, this._then);

  final AdminPresenceLocationEntity _self;
  final $Res Function(AdminPresenceLocationEntity) _then;

/// Create a copy of AdminPresenceLocationEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? count = null,}) {
  return _then(AdminPresenceLocationEntity(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminPresenceLocationEntity].
extension AdminPresenceLocationEntityPatterns on AdminPresenceLocationEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminPresenceLocationEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminPresenceLocationEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminPresenceLocationEntity value)  $default,){
final _that = this;
switch (_that) {
case _AdminPresenceLocationEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminPresenceLocationEntity value)?  $default,){
final _that = this;
switch (_that) {
case _AdminPresenceLocationEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminPresenceLocationEntity() when $default != null:
return $default(_that.name,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  int count)  $default,) {final _that = this;
switch (_that) {
case _AdminPresenceLocationEntity():
return $default(_that.name,_that.count);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  int count)?  $default,) {final _that = this;
switch (_that) {
case _AdminPresenceLocationEntity() when $default != null:
return $default(_that.name,_that.count);case _:
  return null;

}
}

}

/// @nodoc


class _AdminPresenceLocationEntity implements AdminPresenceLocationEntity {
  const _AdminPresenceLocationEntity({required this.name, required this.count});
  

@override final  String? name;
@override final  int count;

/// Create a copy of AdminPresenceLocationEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminPresenceLocationEntityCopyWith<_AdminPresenceLocationEntity> get copyWith => __$AdminPresenceLocationEntityCopyWithImpl<_AdminPresenceLocationEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminPresenceLocationEntity&&(identical(other.name, name) || other.name == name)&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,count);
}

@override
String toString() {
    return 'AdminPresenceLocationEntity(name: $name, count: $count)';
}


}

/// @nodoc
abstract mixin class _$AdminPresenceLocationEntityCopyWith<$Res> implements $AdminPresenceLocationEntityCopyWith<$Res> {
  factory _$AdminPresenceLocationEntityCopyWith(_AdminPresenceLocationEntity value, $Res Function(_AdminPresenceLocationEntity) _then) = __$AdminPresenceLocationEntityCopyWithImpl;
@override @useResult
$Res call({
 String? name, int count
});




}
/// @nodoc
class __$AdminPresenceLocationEntityCopyWithImpl<$Res>
    implements _$AdminPresenceLocationEntityCopyWith<$Res> {
  __$AdminPresenceLocationEntityCopyWithImpl(this._self, this._then);

  final _AdminPresenceLocationEntity _self;
  final $Res Function(_AdminPresenceLocationEntity) _then;

/// Create a copy of AdminPresenceLocationEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? count = null,}) {
  return _then(_AdminPresenceLocationEntity(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
