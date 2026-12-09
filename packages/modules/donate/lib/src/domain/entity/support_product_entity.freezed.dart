// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'support_product_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SupportProductEntity {

 String get id; SupportProductKind get kind;/// Formatted by the store in the storefront's currency, e.g. "€4.99".
 String get priceLabel; double get price;
/// Create a copy of SupportProductEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupportProductEntityCopyWith<SupportProductEntity> get copyWith => _$SupportProductEntityCopyWithImpl<SupportProductEntity>(this as SupportProductEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SupportProductEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupportProductEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.priceLabel, _this.priceLabel) || other.priceLabel == _this.priceLabel)&&(identical(other.price, _this.price) || other.price == _this.price));
}


@override
int get hashCode {
  final _this = this as SupportProductEntity;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.priceLabel,_this.price);
}

@override
String toString() {
  final _this = this as SupportProductEntity;
  return 'SupportProductEntity(id: ${_this.id}, kind: ${_this.kind}, priceLabel: ${_this.priceLabel}, price: ${_this.price})';
}


}

/// @nodoc
abstract mixin class $SupportProductEntityCopyWith<$Res>  {
  factory $SupportProductEntityCopyWith(SupportProductEntity value, $Res Function(SupportProductEntity) _then) = _$SupportProductEntityCopyWithImpl;
@useResult
$Res call({
 String id, SupportProductKind kind, String priceLabel, double price
});




}
/// @nodoc
class _$SupportProductEntityCopyWithImpl<$Res>
    implements $SupportProductEntityCopyWith<$Res> {
  _$SupportProductEntityCopyWithImpl(this._self, this._then);

  final SupportProductEntity _self;
  final $Res Function(SupportProductEntity) _then;

/// Create a copy of SupportProductEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? priceLabel = null,Object? price = null,}) {
  return _then(SupportProductEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as SupportProductKind,priceLabel: null == priceLabel ? _self.priceLabel : priceLabel // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [SupportProductEntity].
extension SupportProductEntityPatterns on SupportProductEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupportProductEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupportProductEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupportProductEntity value)  $default,){
final _that = this;
switch (_that) {
case _SupportProductEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupportProductEntity value)?  $default,){
final _that = this;
switch (_that) {
case _SupportProductEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  SupportProductKind kind,  String priceLabel,  double price)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupportProductEntity() when $default != null:
return $default(_that.id,_that.kind,_that.priceLabel,_that.price);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  SupportProductKind kind,  String priceLabel,  double price)  $default,) {final _that = this;
switch (_that) {
case _SupportProductEntity():
return $default(_that.id,_that.kind,_that.priceLabel,_that.price);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  SupportProductKind kind,  String priceLabel,  double price)?  $default,) {final _that = this;
switch (_that) {
case _SupportProductEntity() when $default != null:
return $default(_that.id,_that.kind,_that.priceLabel,_that.price);case _:
  return null;

}
}

}

/// @nodoc


class _SupportProductEntity extends SupportProductEntity {
  const _SupportProductEntity({required this.id, required this.kind, required this.priceLabel, required this.price}): super._();
  

@override final  String id;
@override final  SupportProductKind kind;
/// Formatted by the store in the storefront's currency, e.g. "€4.99".
@override final  String priceLabel;
@override final  double price;

/// Create a copy of SupportProductEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupportProductEntityCopyWith<_SupportProductEntity> get copyWith => __$SupportProductEntityCopyWithImpl<_SupportProductEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupportProductEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.priceLabel, priceLabel) || other.priceLabel == priceLabel)&&(identical(other.price, price) || other.price == price));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,priceLabel,price);
}

@override
String toString() {
    return 'SupportProductEntity(id: $id, kind: $kind, priceLabel: $priceLabel, price: $price)';
}


}

/// @nodoc
abstract mixin class _$SupportProductEntityCopyWith<$Res> implements $SupportProductEntityCopyWith<$Res> {
  factory _$SupportProductEntityCopyWith(_SupportProductEntity value, $Res Function(_SupportProductEntity) _then) = __$SupportProductEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, SupportProductKind kind, String priceLabel, double price
});




}
/// @nodoc
class __$SupportProductEntityCopyWithImpl<$Res>
    implements _$SupportProductEntityCopyWith<$Res> {
  __$SupportProductEntityCopyWithImpl(this._self, this._then);

  final _SupportProductEntity _self;
  final $Res Function(_SupportProductEntity) _then;

/// Create a copy of SupportProductEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? priceLabel = null,Object? price = null,}) {
  return _then(_SupportProductEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as SupportProductKind,priceLabel: null == priceLabel ? _self.priceLabel : priceLabel // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
