// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'supporter_status_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SupporterStatusEntity {

 bool get hasActiveSubscription;/// The subscription existed once and has ended.
 bool get hasPastSubscription; int get tipCount;/// Where the user manages or cancels the subscription.
 String? get managementUrl;
/// Create a copy of SupporterStatusEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupporterStatusEntityCopyWith<SupporterStatusEntity> get copyWith => _$SupporterStatusEntityCopyWithImpl<SupporterStatusEntity>(this as SupporterStatusEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SupporterStatusEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupporterStatusEntity&&(identical(other.hasActiveSubscription, _this.hasActiveSubscription) || other.hasActiveSubscription == _this.hasActiveSubscription)&&(identical(other.hasPastSubscription, _this.hasPastSubscription) || other.hasPastSubscription == _this.hasPastSubscription)&&(identical(other.tipCount, _this.tipCount) || other.tipCount == _this.tipCount)&&(identical(other.managementUrl, _this.managementUrl) || other.managementUrl == _this.managementUrl));
}


@override
int get hashCode {
  final _this = this as SupporterStatusEntity;
  return Object.hash(runtimeType,_this.hasActiveSubscription,_this.hasPastSubscription,_this.tipCount,_this.managementUrl);
}

@override
String toString() {
  final _this = this as SupporterStatusEntity;
  return 'SupporterStatusEntity(hasActiveSubscription: ${_this.hasActiveSubscription}, hasPastSubscription: ${_this.hasPastSubscription}, tipCount: ${_this.tipCount}, managementUrl: ${_this.managementUrl})';
}


}

/// @nodoc
abstract mixin class $SupporterStatusEntityCopyWith<$Res>  {
  factory $SupporterStatusEntityCopyWith(SupporterStatusEntity value, $Res Function(SupporterStatusEntity) _then) = _$SupporterStatusEntityCopyWithImpl;
@useResult
$Res call({
 bool hasActiveSubscription, bool hasPastSubscription, int tipCount, String? managementUrl
});




}
/// @nodoc
class _$SupporterStatusEntityCopyWithImpl<$Res>
    implements $SupporterStatusEntityCopyWith<$Res> {
  _$SupporterStatusEntityCopyWithImpl(this._self, this._then);

  final SupporterStatusEntity _self;
  final $Res Function(SupporterStatusEntity) _then;

/// Create a copy of SupporterStatusEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hasActiveSubscription = null,Object? hasPastSubscription = null,Object? tipCount = null,Object? managementUrl = freezed,}) {
  return _then(SupporterStatusEntity(
hasActiveSubscription: null == hasActiveSubscription ? _self.hasActiveSubscription : hasActiveSubscription // ignore: cast_nullable_to_non_nullable
as bool,hasPastSubscription: null == hasPastSubscription ? _self.hasPastSubscription : hasPastSubscription // ignore: cast_nullable_to_non_nullable
as bool,tipCount: null == tipCount ? _self.tipCount : tipCount // ignore: cast_nullable_to_non_nullable
as int,managementUrl: freezed == managementUrl ? _self.managementUrl : managementUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SupporterStatusEntity].
extension SupporterStatusEntityPatterns on SupporterStatusEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupporterStatusEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupporterStatusEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupporterStatusEntity value)  $default,){
final _that = this;
switch (_that) {
case _SupporterStatusEntity():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupporterStatusEntity value)?  $default,){
final _that = this;
switch (_that) {
case _SupporterStatusEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool hasActiveSubscription,  bool hasPastSubscription,  int tipCount,  String? managementUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupporterStatusEntity() when $default != null:
return $default(_that.hasActiveSubscription,_that.hasPastSubscription,_that.tipCount,_that.managementUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool hasActiveSubscription,  bool hasPastSubscription,  int tipCount,  String? managementUrl)  $default,) {final _that = this;
switch (_that) {
case _SupporterStatusEntity():
return $default(_that.hasActiveSubscription,_that.hasPastSubscription,_that.tipCount,_that.managementUrl);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool hasActiveSubscription,  bool hasPastSubscription,  int tipCount,  String? managementUrl)?  $default,) {final _that = this;
switch (_that) {
case _SupporterStatusEntity() when $default != null:
return $default(_that.hasActiveSubscription,_that.hasPastSubscription,_that.tipCount,_that.managementUrl);case _:
  return null;

}
}

}

/// @nodoc


class _SupporterStatusEntity extends SupporterStatusEntity {
  const _SupporterStatusEntity({this.hasActiveSubscription = false, this.hasPastSubscription = false, this.tipCount = 0, this.managementUrl}): super._();
  

@override@JsonKey() final  bool hasActiveSubscription;
/// The subscription existed once and has ended.
@override@JsonKey() final  bool hasPastSubscription;
@override@JsonKey() final  int tipCount;
/// Where the user manages or cancels the subscription.
@override final  String? managementUrl;

/// Create a copy of SupporterStatusEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupporterStatusEntityCopyWith<_SupporterStatusEntity> get copyWith => __$SupporterStatusEntityCopyWithImpl<_SupporterStatusEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupporterStatusEntity&&(identical(other.hasActiveSubscription, hasActiveSubscription) || other.hasActiveSubscription == hasActiveSubscription)&&(identical(other.hasPastSubscription, hasPastSubscription) || other.hasPastSubscription == hasPastSubscription)&&(identical(other.tipCount, tipCount) || other.tipCount == tipCount)&&(identical(other.managementUrl, managementUrl) || other.managementUrl == managementUrl));
}


@override
int get hashCode {
    return Object.hash(runtimeType,hasActiveSubscription,hasPastSubscription,tipCount,managementUrl);
}

@override
String toString() {
    return 'SupporterStatusEntity(hasActiveSubscription: $hasActiveSubscription, hasPastSubscription: $hasPastSubscription, tipCount: $tipCount, managementUrl: $managementUrl)';
}


}

/// @nodoc
abstract mixin class _$SupporterStatusEntityCopyWith<$Res> implements $SupporterStatusEntityCopyWith<$Res> {
  factory _$SupporterStatusEntityCopyWith(_SupporterStatusEntity value, $Res Function(_SupporterStatusEntity) _then) = __$SupporterStatusEntityCopyWithImpl;
@override @useResult
$Res call({
 bool hasActiveSubscription, bool hasPastSubscription, int tipCount, String? managementUrl
});




}
/// @nodoc
class __$SupporterStatusEntityCopyWithImpl<$Res>
    implements _$SupporterStatusEntityCopyWith<$Res> {
  __$SupporterStatusEntityCopyWithImpl(this._self, this._then);

  final _SupporterStatusEntity _self;
  final $Res Function(_SupporterStatusEntity) _then;

/// Create a copy of SupporterStatusEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hasActiveSubscription = null,Object? hasPastSubscription = null,Object? tipCount = null,Object? managementUrl = freezed,}) {
  return _then(_SupporterStatusEntity(
hasActiveSubscription: null == hasActiveSubscription ? _self.hasActiveSubscription : hasActiveSubscription // ignore: cast_nullable_to_non_nullable
as bool,hasPastSubscription: null == hasPastSubscription ? _self.hasPastSubscription : hasPastSubscription // ignore: cast_nullable_to_non_nullable
as bool,tipCount: null == tipCount ? _self.tipCount : tipCount // ignore: cast_nullable_to_non_nullable
as int,managementUrl: freezed == managementUrl ? _self.managementUrl : managementUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
