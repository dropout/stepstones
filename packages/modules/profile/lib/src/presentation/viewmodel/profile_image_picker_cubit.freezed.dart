// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_image_picker_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileImagePickerState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileImagePickerState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileImagePickerState()';
}


}

/// @nodoc
class $ProfileImagePickerStateCopyWith<$Res>  {
$ProfileImagePickerStateCopyWith(ProfileImagePickerState _, $Res Function(ProfileImagePickerState) __);
}


/// Adds pattern-matching-related methods to [ProfileImagePickerState].
extension ProfileImagePickerStatePatterns on ProfileImagePickerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ProfileImagePickerInitialState value)?  initial,TResult Function( ProfileImagePickerLoadingState value)?  loading,TResult Function( ProfileImagePickerReadyState value)?  ready,TResult Function( ProfileImagePickerSelectedState value)?  selected,TResult Function( ProfileImagePickerFailedState value)?  failed,TResult Function( ProfileImagePickerErrorState value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ProfileImagePickerInitialState() when initial != null:
return initial(_that);case ProfileImagePickerLoadingState() when loading != null:
return loading(_that);case ProfileImagePickerReadyState() when ready != null:
return ready(_that);case ProfileImagePickerSelectedState() when selected != null:
return selected(_that);case ProfileImagePickerFailedState() when failed != null:
return failed(_that);case ProfileImagePickerErrorState() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ProfileImagePickerInitialState value)  initial,required TResult Function( ProfileImagePickerLoadingState value)  loading,required TResult Function( ProfileImagePickerReadyState value)  ready,required TResult Function( ProfileImagePickerSelectedState value)  selected,required TResult Function( ProfileImagePickerFailedState value)  failed,required TResult Function( ProfileImagePickerErrorState value)  error,}){
final _that = this;
switch (_that) {
case ProfileImagePickerInitialState():
return initial(_that);case ProfileImagePickerLoadingState():
return loading(_that);case ProfileImagePickerReadyState():
return ready(_that);case ProfileImagePickerSelectedState():
return selected(_that);case ProfileImagePickerFailedState():
return failed(_that);case ProfileImagePickerErrorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ProfileImagePickerInitialState value)?  initial,TResult? Function( ProfileImagePickerLoadingState value)?  loading,TResult? Function( ProfileImagePickerReadyState value)?  ready,TResult? Function( ProfileImagePickerSelectedState value)?  selected,TResult? Function( ProfileImagePickerFailedState value)?  failed,TResult? Function( ProfileImagePickerErrorState value)?  error,}){
final _that = this;
switch (_that) {
case ProfileImagePickerInitialState() when initial != null:
return initial(_that);case ProfileImagePickerLoadingState() when loading != null:
return loading(_that);case ProfileImagePickerReadyState() when ready != null:
return ready(_that);case ProfileImagePickerSelectedState() when selected != null:
return selected(_that);case ProfileImagePickerFailedState() when failed != null:
return failed(_that);case ProfileImagePickerErrorState() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( bool isPicking)?  ready,TResult Function( Uint8List imageData)?  selected,TResult Function( ProfileImagePickerError error,  Object? details)?  failed,TResult Function()?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ProfileImagePickerInitialState() when initial != null:
return initial();case ProfileImagePickerLoadingState() when loading != null:
return loading();case ProfileImagePickerReadyState() when ready != null:
return ready(_that.isPicking);case ProfileImagePickerSelectedState() when selected != null:
return selected(_that.imageData);case ProfileImagePickerFailedState() when failed != null:
return failed(_that.error,_that.details);case ProfileImagePickerErrorState() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( bool isPicking)  ready,required TResult Function( Uint8List imageData)  selected,required TResult Function( ProfileImagePickerError error,  Object? details)  failed,required TResult Function()  error,}) {final _that = this;
switch (_that) {
case ProfileImagePickerInitialState():
return initial();case ProfileImagePickerLoadingState():
return loading();case ProfileImagePickerReadyState():
return ready(_that.isPicking);case ProfileImagePickerSelectedState():
return selected(_that.imageData);case ProfileImagePickerFailedState():
return failed(_that.error,_that.details);case ProfileImagePickerErrorState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( bool isPicking)?  ready,TResult? Function( Uint8List imageData)?  selected,TResult? Function( ProfileImagePickerError error,  Object? details)?  failed,TResult? Function()?  error,}) {final _that = this;
switch (_that) {
case ProfileImagePickerInitialState() when initial != null:
return initial();case ProfileImagePickerLoadingState() when loading != null:
return loading();case ProfileImagePickerReadyState() when ready != null:
return ready(_that.isPicking);case ProfileImagePickerSelectedState() when selected != null:
return selected(_that.imageData);case ProfileImagePickerFailedState() when failed != null:
return failed(_that.error,_that.details);case ProfileImagePickerErrorState() when error != null:
return error();case _:
  return null;

}
}

}

/// @nodoc


class ProfileImagePickerInitialState extends ProfileImagePickerState {
  const ProfileImagePickerInitialState(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileImagePickerInitialState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileImagePickerState.initial()';
}


}




/// @nodoc


class ProfileImagePickerLoadingState extends ProfileImagePickerState {
  const ProfileImagePickerLoadingState(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileImagePickerLoadingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileImagePickerState.loading()';
}


}




/// @nodoc


class ProfileImagePickerReadyState extends ProfileImagePickerState {
  const ProfileImagePickerReadyState({this.isPicking = false}): super._();
  

@JsonKey() final  bool isPicking;

/// Create a copy of ProfileImagePickerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileImagePickerReadyStateCopyWith<ProfileImagePickerReadyState> get copyWith => _$ProfileImagePickerReadyStateCopyWithImpl<ProfileImagePickerReadyState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileImagePickerReadyState&&(identical(other.isPicking, isPicking) || other.isPicking == isPicking));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isPicking);
}

@override
String toString() {
    return 'ProfileImagePickerState.ready(isPicking: $isPicking)';
}


}

/// @nodoc
abstract mixin class $ProfileImagePickerReadyStateCopyWith<$Res> implements $ProfileImagePickerStateCopyWith<$Res> {
  factory $ProfileImagePickerReadyStateCopyWith(ProfileImagePickerReadyState value, $Res Function(ProfileImagePickerReadyState) _then) = _$ProfileImagePickerReadyStateCopyWithImpl;
@useResult
$Res call({
 bool isPicking
});




}
/// @nodoc
class _$ProfileImagePickerReadyStateCopyWithImpl<$Res>
    implements $ProfileImagePickerReadyStateCopyWith<$Res> {
  _$ProfileImagePickerReadyStateCopyWithImpl(this._self, this._then);

  final ProfileImagePickerReadyState _self;
  final $Res Function(ProfileImagePickerReadyState) _then;

/// Create a copy of ProfileImagePickerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isPicking = null,}) {
  return _then(ProfileImagePickerReadyState(
isPicking: null == isPicking ? _self.isPicking : isPicking // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ProfileImagePickerSelectedState extends ProfileImagePickerState {
  const ProfileImagePickerSelectedState(this.imageData): super._();
  

 final  Uint8List imageData;

/// Create a copy of ProfileImagePickerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileImagePickerSelectedStateCopyWith<ProfileImagePickerSelectedState> get copyWith => _$ProfileImagePickerSelectedStateCopyWithImpl<ProfileImagePickerSelectedState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileImagePickerSelectedState&&const DeepCollectionEquality().equals(other.imageData, imageData));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(imageData));
}

@override
String toString() {
    return 'ProfileImagePickerState.selected(imageData: $imageData)';
}


}

/// @nodoc
abstract mixin class $ProfileImagePickerSelectedStateCopyWith<$Res> implements $ProfileImagePickerStateCopyWith<$Res> {
  factory $ProfileImagePickerSelectedStateCopyWith(ProfileImagePickerSelectedState value, $Res Function(ProfileImagePickerSelectedState) _then) = _$ProfileImagePickerSelectedStateCopyWithImpl;
@useResult
$Res call({
 Uint8List imageData
});




}
/// @nodoc
class _$ProfileImagePickerSelectedStateCopyWithImpl<$Res>
    implements $ProfileImagePickerSelectedStateCopyWith<$Res> {
  _$ProfileImagePickerSelectedStateCopyWithImpl(this._self, this._then);

  final ProfileImagePickerSelectedState _self;
  final $Res Function(ProfileImagePickerSelectedState) _then;

/// Create a copy of ProfileImagePickerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? imageData = null,}) {
  return _then(ProfileImagePickerSelectedState(
null == imageData ? _self.imageData : imageData // ignore: cast_nullable_to_non_nullable
as Uint8List,
  ));
}


}

/// @nodoc


class ProfileImagePickerFailedState extends ProfileImagePickerState {
  const ProfileImagePickerFailedState(this.error, [this.details]): super._();
  

 final  ProfileImagePickerError error;
 final  Object? details;

/// Create a copy of ProfileImagePickerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileImagePickerFailedStateCopyWith<ProfileImagePickerFailedState> get copyWith => _$ProfileImagePickerFailedStateCopyWithImpl<ProfileImagePickerFailedState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileImagePickerFailedState&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other.details, details));
}


@override
int get hashCode {
    return Object.hash(runtimeType,error,const DeepCollectionEquality().hash(details));
}

@override
String toString() {
    return 'ProfileImagePickerState.failed(error: $error, details: $details)';
}


}

/// @nodoc
abstract mixin class $ProfileImagePickerFailedStateCopyWith<$Res> implements $ProfileImagePickerStateCopyWith<$Res> {
  factory $ProfileImagePickerFailedStateCopyWith(ProfileImagePickerFailedState value, $Res Function(ProfileImagePickerFailedState) _then) = _$ProfileImagePickerFailedStateCopyWithImpl;
@useResult
$Res call({
 ProfileImagePickerError error, Object? details
});




}
/// @nodoc
class _$ProfileImagePickerFailedStateCopyWithImpl<$Res>
    implements $ProfileImagePickerFailedStateCopyWith<$Res> {
  _$ProfileImagePickerFailedStateCopyWithImpl(this._self, this._then);

  final ProfileImagePickerFailedState _self;
  final $Res Function(ProfileImagePickerFailedState) _then;

/// Create a copy of ProfileImagePickerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,Object? details = freezed,}) {
  return _then(ProfileImagePickerFailedState(
null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ProfileImagePickerError,freezed == details ? _self.details : details ,
  ));
}


}

/// @nodoc


class ProfileImagePickerErrorState extends ProfileImagePickerState {
  const ProfileImagePickerErrorState(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileImagePickerErrorState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileImagePickerState.error()';
}


}




// dart format on
