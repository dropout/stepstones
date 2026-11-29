// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'location_prompt_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LocationPromptState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationPromptState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LocationPromptState()';
}


}

/// @nodoc
class $LocationPromptStateCopyWith<$Res>  {
$LocationPromptStateCopyWith(LocationPromptState _, $Res Function(LocationPromptState) __);
}


/// Adds pattern-matching-related methods to [LocationPromptState].
extension LocationPromptStatePatterns on LocationPromptState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LocationPromptHidden value)?  hidden,TResult Function( LocationPromptVisible value)?  prompt,TResult Function( LocationPromptSaved value)?  saved,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LocationPromptHidden() when hidden != null:
return hidden(_that);case LocationPromptVisible() when prompt != null:
return prompt(_that);case LocationPromptSaved() when saved != null:
return saved(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LocationPromptHidden value)  hidden,required TResult Function( LocationPromptVisible value)  prompt,required TResult Function( LocationPromptSaved value)  saved,}){
final _that = this;
switch (_that) {
case LocationPromptHidden():
return hidden(_that);case LocationPromptVisible():
return prompt(_that);case LocationPromptSaved():
return saved(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LocationPromptHidden value)?  hidden,TResult? Function( LocationPromptVisible value)?  prompt,TResult? Function( LocationPromptSaved value)?  saved,}){
final _that = this;
switch (_that) {
case LocationPromptHidden() when hidden != null:
return hidden(_that);case LocationPromptVisible() when prompt != null:
return prompt(_that);case LocationPromptSaved() when saved != null:
return saved(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  hidden,TResult Function()?  prompt,TResult Function( Location location)?  saved,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LocationPromptHidden() when hidden != null:
return hidden();case LocationPromptVisible() when prompt != null:
return prompt();case LocationPromptSaved() when saved != null:
return saved(_that.location);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  hidden,required TResult Function()  prompt,required TResult Function( Location location)  saved,}) {final _that = this;
switch (_that) {
case LocationPromptHidden():
return hidden();case LocationPromptVisible():
return prompt();case LocationPromptSaved():
return saved(_that.location);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  hidden,TResult? Function()?  prompt,TResult? Function( Location location)?  saved,}) {final _that = this;
switch (_that) {
case LocationPromptHidden() when hidden != null:
return hidden();case LocationPromptVisible() when prompt != null:
return prompt();case LocationPromptSaved() when saved != null:
return saved(_that.location);case _:
  return null;

}
}

}

/// @nodoc


class LocationPromptHidden implements LocationPromptState {
  const LocationPromptHidden();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationPromptHidden);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LocationPromptState.hidden()';
}


}




/// @nodoc


class LocationPromptVisible implements LocationPromptState {
  const LocationPromptVisible();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationPromptVisible);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LocationPromptState.prompt()';
}


}




/// @nodoc


class LocationPromptSaved implements LocationPromptState {
  const LocationPromptSaved({required this.location});
  

 final  Location location;

/// Create a copy of LocationPromptState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationPromptSavedCopyWith<LocationPromptSaved> get copyWith => _$LocationPromptSavedCopyWithImpl<LocationPromptSaved>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationPromptSaved&&(identical(other.location, location) || other.location == location));
}


@override
int get hashCode {
    return Object.hash(runtimeType,location);
}

@override
String toString() {
    return 'LocationPromptState.saved(location: $location)';
}


}

/// @nodoc
abstract mixin class $LocationPromptSavedCopyWith<$Res> implements $LocationPromptStateCopyWith<$Res> {
  factory $LocationPromptSavedCopyWith(LocationPromptSaved value, $Res Function(LocationPromptSaved) _then) = _$LocationPromptSavedCopyWithImpl;
@useResult
$Res call({
 Location location
});


$LocationCopyWith<$Res> get location;

}
/// @nodoc
class _$LocationPromptSavedCopyWithImpl<$Res>
    implements $LocationPromptSavedCopyWith<$Res> {
  _$LocationPromptSavedCopyWithImpl(this._self, this._then);

  final LocationPromptSaved _self;
  final $Res Function(LocationPromptSaved) _then;

/// Create a copy of LocationPromptState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? location = null,}) {
  return _then(LocationPromptSaved(
location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as Location,
  ));
}

/// Create a copy of LocationPromptState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocationCopyWith<$Res> get location {
  
  return $LocationCopyWith<$Res>(_self.location, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}

// dart format on
