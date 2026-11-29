// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_access_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminAccessState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminAccessState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdminAccessState()';
}


}

/// @nodoc
class $AdminAccessStateCopyWith<$Res>  {
$AdminAccessStateCopyWith(AdminAccessState _, $Res Function(AdminAccessState) __);
}


/// Adds pattern-matching-related methods to [AdminAccessState].
extension AdminAccessStatePatterns on AdminAccessState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AdminAccessCheckingState value)?  checking,TResult Function( AdminAccessSignedOutState value)?  signedOut,TResult Function( AdminAccessSigningInState value)?  signingIn,TResult Function( AdminAccessSigningOutState value)?  signingOut,TResult Function( AdminAccessUnauthorizedState value)?  unauthorized,TResult Function( AdminAccessAuthorizedState value)?  authorized,TResult Function( AdminAccessErrorState value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AdminAccessCheckingState() when checking != null:
return checking(_that);case AdminAccessSignedOutState() when signedOut != null:
return signedOut(_that);case AdminAccessSigningInState() when signingIn != null:
return signingIn(_that);case AdminAccessSigningOutState() when signingOut != null:
return signingOut(_that);case AdminAccessUnauthorizedState() when unauthorized != null:
return unauthorized(_that);case AdminAccessAuthorizedState() when authorized != null:
return authorized(_that);case AdminAccessErrorState() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AdminAccessCheckingState value)  checking,required TResult Function( AdminAccessSignedOutState value)  signedOut,required TResult Function( AdminAccessSigningInState value)  signingIn,required TResult Function( AdminAccessSigningOutState value)  signingOut,required TResult Function( AdminAccessUnauthorizedState value)  unauthorized,required TResult Function( AdminAccessAuthorizedState value)  authorized,required TResult Function( AdminAccessErrorState value)  error,}){
final _that = this;
switch (_that) {
case AdminAccessCheckingState():
return checking(_that);case AdminAccessSignedOutState():
return signedOut(_that);case AdminAccessSigningInState():
return signingIn(_that);case AdminAccessSigningOutState():
return signingOut(_that);case AdminAccessUnauthorizedState():
return unauthorized(_that);case AdminAccessAuthorizedState():
return authorized(_that);case AdminAccessErrorState():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AdminAccessCheckingState value)?  checking,TResult? Function( AdminAccessSignedOutState value)?  signedOut,TResult? Function( AdminAccessSigningInState value)?  signingIn,TResult? Function( AdminAccessSigningOutState value)?  signingOut,TResult? Function( AdminAccessUnauthorizedState value)?  unauthorized,TResult? Function( AdminAccessAuthorizedState value)?  authorized,TResult? Function( AdminAccessErrorState value)?  error,}){
final _that = this;
switch (_that) {
case AdminAccessCheckingState() when checking != null:
return checking(_that);case AdminAccessSignedOutState() when signedOut != null:
return signedOut(_that);case AdminAccessSigningInState() when signingIn != null:
return signingIn(_that);case AdminAccessSigningOutState() when signingOut != null:
return signingOut(_that);case AdminAccessUnauthorizedState() when unauthorized != null:
return unauthorized(_that);case AdminAccessAuthorizedState() when authorized != null:
return authorized(_that);case AdminAccessErrorState() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  checking,TResult Function( bool signInFailed)?  signedOut,TResult Function()?  signingIn,TResult Function()?  signingOut,TResult Function( String? email)?  unauthorized,TResult Function( String userId,  String? email)?  authorized,TResult Function()?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AdminAccessCheckingState() when checking != null:
return checking();case AdminAccessSignedOutState() when signedOut != null:
return signedOut(_that.signInFailed);case AdminAccessSigningInState() when signingIn != null:
return signingIn();case AdminAccessSigningOutState() when signingOut != null:
return signingOut();case AdminAccessUnauthorizedState() when unauthorized != null:
return unauthorized(_that.email);case AdminAccessAuthorizedState() when authorized != null:
return authorized(_that.userId,_that.email);case AdminAccessErrorState() when error != null:
return error();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  checking,required TResult Function( bool signInFailed)  signedOut,required TResult Function()  signingIn,required TResult Function()  signingOut,required TResult Function( String? email)  unauthorized,required TResult Function( String userId,  String? email)  authorized,required TResult Function()  error,}) {final _that = this;
switch (_that) {
case AdminAccessCheckingState():
return checking();case AdminAccessSignedOutState():
return signedOut(_that.signInFailed);case AdminAccessSigningInState():
return signingIn();case AdminAccessSigningOutState():
return signingOut();case AdminAccessUnauthorizedState():
return unauthorized(_that.email);case AdminAccessAuthorizedState():
return authorized(_that.userId,_that.email);case AdminAccessErrorState():
return error();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  checking,TResult? Function( bool signInFailed)?  signedOut,TResult? Function()?  signingIn,TResult? Function()?  signingOut,TResult? Function( String? email)?  unauthorized,TResult? Function( String userId,  String? email)?  authorized,TResult? Function()?  error,}) {final _that = this;
switch (_that) {
case AdminAccessCheckingState() when checking != null:
return checking();case AdminAccessSignedOutState() when signedOut != null:
return signedOut(_that.signInFailed);case AdminAccessSigningInState() when signingIn != null:
return signingIn();case AdminAccessSigningOutState() when signingOut != null:
return signingOut();case AdminAccessUnauthorizedState() when unauthorized != null:
return unauthorized(_that.email);case AdminAccessAuthorizedState() when authorized != null:
return authorized(_that.userId,_that.email);case AdminAccessErrorState() when error != null:
return error();case _:
  return null;

}
}

}

/// @nodoc


class AdminAccessCheckingState extends AdminAccessState {
  const AdminAccessCheckingState(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminAccessCheckingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdminAccessState.checking()';
}


}




/// @nodoc


class AdminAccessSignedOutState extends AdminAccessState {
  const AdminAccessSignedOutState({this.signInFailed = false}): super._();
  

@JsonKey() final  bool signInFailed;

/// Create a copy of AdminAccessState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminAccessSignedOutStateCopyWith<AdminAccessSignedOutState> get copyWith => _$AdminAccessSignedOutStateCopyWithImpl<AdminAccessSignedOutState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminAccessSignedOutState&&(identical(other.signInFailed, signInFailed) || other.signInFailed == signInFailed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,signInFailed);
}

@override
String toString() {
    return 'AdminAccessState.signedOut(signInFailed: $signInFailed)';
}


}

/// @nodoc
abstract mixin class $AdminAccessSignedOutStateCopyWith<$Res> implements $AdminAccessStateCopyWith<$Res> {
  factory $AdminAccessSignedOutStateCopyWith(AdminAccessSignedOutState value, $Res Function(AdminAccessSignedOutState) _then) = _$AdminAccessSignedOutStateCopyWithImpl;
@useResult
$Res call({
 bool signInFailed
});




}
/// @nodoc
class _$AdminAccessSignedOutStateCopyWithImpl<$Res>
    implements $AdminAccessSignedOutStateCopyWith<$Res> {
  _$AdminAccessSignedOutStateCopyWithImpl(this._self, this._then);

  final AdminAccessSignedOutState _self;
  final $Res Function(AdminAccessSignedOutState) _then;

/// Create a copy of AdminAccessState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? signInFailed = null,}) {
  return _then(AdminAccessSignedOutState(
signInFailed: null == signInFailed ? _self.signInFailed : signInFailed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class AdminAccessSigningInState extends AdminAccessState {
  const AdminAccessSigningInState(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminAccessSigningInState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdminAccessState.signingIn()';
}


}




/// @nodoc


class AdminAccessSigningOutState extends AdminAccessState {
  const AdminAccessSigningOutState(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminAccessSigningOutState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdminAccessState.signingOut()';
}


}




/// @nodoc


class AdminAccessUnauthorizedState extends AdminAccessState {
  const AdminAccessUnauthorizedState({this.email}): super._();
  

 final  String? email;

/// Create a copy of AdminAccessState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminAccessUnauthorizedStateCopyWith<AdminAccessUnauthorizedState> get copyWith => _$AdminAccessUnauthorizedStateCopyWithImpl<AdminAccessUnauthorizedState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminAccessUnauthorizedState&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email);
}

@override
String toString() {
    return 'AdminAccessState.unauthorized(email: $email)';
}


}

/// @nodoc
abstract mixin class $AdminAccessUnauthorizedStateCopyWith<$Res> implements $AdminAccessStateCopyWith<$Res> {
  factory $AdminAccessUnauthorizedStateCopyWith(AdminAccessUnauthorizedState value, $Res Function(AdminAccessUnauthorizedState) _then) = _$AdminAccessUnauthorizedStateCopyWithImpl;
@useResult
$Res call({
 String? email
});




}
/// @nodoc
class _$AdminAccessUnauthorizedStateCopyWithImpl<$Res>
    implements $AdminAccessUnauthorizedStateCopyWith<$Res> {
  _$AdminAccessUnauthorizedStateCopyWithImpl(this._self, this._then);

  final AdminAccessUnauthorizedState _self;
  final $Res Function(AdminAccessUnauthorizedState) _then;

/// Create a copy of AdminAccessState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = freezed,}) {
  return _then(AdminAccessUnauthorizedState(
email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class AdminAccessAuthorizedState extends AdminAccessState {
  const AdminAccessAuthorizedState({required this.userId, this.email}): super._();
  

 final  String userId;
 final  String? email;

/// Create a copy of AdminAccessState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminAccessAuthorizedStateCopyWith<AdminAccessAuthorizedState> get copyWith => _$AdminAccessAuthorizedStateCopyWithImpl<AdminAccessAuthorizedState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminAccessAuthorizedState&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode {
    return Object.hash(runtimeType,userId,email);
}

@override
String toString() {
    return 'AdminAccessState.authorized(userId: $userId, email: $email)';
}


}

/// @nodoc
abstract mixin class $AdminAccessAuthorizedStateCopyWith<$Res> implements $AdminAccessStateCopyWith<$Res> {
  factory $AdminAccessAuthorizedStateCopyWith(AdminAccessAuthorizedState value, $Res Function(AdminAccessAuthorizedState) _then) = _$AdminAccessAuthorizedStateCopyWithImpl;
@useResult
$Res call({
 String userId, String? email
});




}
/// @nodoc
class _$AdminAccessAuthorizedStateCopyWithImpl<$Res>
    implements $AdminAccessAuthorizedStateCopyWith<$Res> {
  _$AdminAccessAuthorizedStateCopyWithImpl(this._self, this._then);

  final AdminAccessAuthorizedState _self;
  final $Res Function(AdminAccessAuthorizedState) _then;

/// Create a copy of AdminAccessState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? email = freezed,}) {
  return _then(AdminAccessAuthorizedState(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class AdminAccessErrorState extends AdminAccessState {
  const AdminAccessErrorState(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminAccessErrorState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdminAccessState.error()';
}


}




// dart format on
