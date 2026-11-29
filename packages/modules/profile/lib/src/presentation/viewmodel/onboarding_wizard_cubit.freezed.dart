// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onboarding_wizard_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OnboardingWizardState {

 OnboardingWizardStep get step; ProcessingState get saving;
/// Create a copy of OnboardingWizardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingWizardStateCopyWith<OnboardingWizardState> get copyWith => _$OnboardingWizardStateCopyWithImpl<OnboardingWizardState>(this as OnboardingWizardState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OnboardingWizardState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingWizardState&&(identical(other.step, _this.step) || other.step == _this.step)&&(identical(other.saving, _this.saving) || other.saving == _this.saving));
}


@override
int get hashCode {
  final _this = this as OnboardingWizardState;
  return Object.hash(runtimeType,_this.step,_this.saving);
}

@override
String toString() {
  final _this = this as OnboardingWizardState;
  return 'OnboardingWizardState(step: ${_this.step}, saving: ${_this.saving})';
}


}

/// @nodoc
abstract mixin class $OnboardingWizardStateCopyWith<$Res>  {
  factory $OnboardingWizardStateCopyWith(OnboardingWizardState value, $Res Function(OnboardingWizardState) _then) = _$OnboardingWizardStateCopyWithImpl;
@useResult
$Res call({
 OnboardingWizardStep step, ProcessingState saving
});




}
/// @nodoc
class _$OnboardingWizardStateCopyWithImpl<$Res>
    implements $OnboardingWizardStateCopyWith<$Res> {
  _$OnboardingWizardStateCopyWithImpl(this._self, this._then);

  final OnboardingWizardState _self;
  final $Res Function(OnboardingWizardState) _then;

/// Create a copy of OnboardingWizardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step = null,Object? saving = null,}) {
  return _then(OnboardingWizardState(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as OnboardingWizardStep,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as ProcessingState,
  ));
}

}


/// Adds pattern-matching-related methods to [OnboardingWizardState].
extension OnboardingWizardStatePatterns on OnboardingWizardState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OnboardingWizardState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnboardingWizardState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OnboardingWizardState value)  $default,){
final _that = this;
switch (_that) {
case _OnboardingWizardState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OnboardingWizardState value)?  $default,){
final _that = this;
switch (_that) {
case _OnboardingWizardState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OnboardingWizardStep step,  ProcessingState saving)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnboardingWizardState() when $default != null:
return $default(_that.step,_that.saving);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OnboardingWizardStep step,  ProcessingState saving)  $default,) {final _that = this;
switch (_that) {
case _OnboardingWizardState():
return $default(_that.step,_that.saving);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OnboardingWizardStep step,  ProcessingState saving)?  $default,) {final _that = this;
switch (_that) {
case _OnboardingWizardState() when $default != null:
return $default(_that.step,_that.saving);case _:
  return null;

}
}

}

/// @nodoc


class _OnboardingWizardState implements OnboardingWizardState {
  const _OnboardingWizardState({this.step = OnboardingWizardStep.intro, this.saving = ProcessingState.idle});
  

@override@JsonKey() final  OnboardingWizardStep step;
@override@JsonKey() final  ProcessingState saving;

/// Create a copy of OnboardingWizardState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnboardingWizardStateCopyWith<_OnboardingWizardState> get copyWith => __$OnboardingWizardStateCopyWithImpl<_OnboardingWizardState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnboardingWizardState&&(identical(other.step, step) || other.step == step)&&(identical(other.saving, saving) || other.saving == saving));
}


@override
int get hashCode {
    return Object.hash(runtimeType,step,saving);
}

@override
String toString() {
    return 'OnboardingWizardState(step: $step, saving: $saving)';
}


}

/// @nodoc
abstract mixin class _$OnboardingWizardStateCopyWith<$Res> implements $OnboardingWizardStateCopyWith<$Res> {
  factory _$OnboardingWizardStateCopyWith(_OnboardingWizardState value, $Res Function(_OnboardingWizardState) _then) = __$OnboardingWizardStateCopyWithImpl;
@override @useResult
$Res call({
 OnboardingWizardStep step, ProcessingState saving
});




}
/// @nodoc
class __$OnboardingWizardStateCopyWithImpl<$Res>
    implements _$OnboardingWizardStateCopyWith<$Res> {
  __$OnboardingWizardStateCopyWithImpl(this._self, this._then);

  final _OnboardingWizardState _self;
  final $Res Function(_OnboardingWizardState) _then;

/// Create a copy of OnboardingWizardState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = null,Object? saving = null,}) {
  return _then(_OnboardingWizardState(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as OnboardingWizardStep,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as ProcessingState,
  ));
}


}

// dart format on
