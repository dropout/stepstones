// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'support_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SupportState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SupportState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SupportState()';
}


}

/// @nodoc
class $SupportStateCopyWith<$Res>  {
$SupportStateCopyWith(SupportState _, $Res Function(SupportState) __);
}


/// Adds pattern-matching-related methods to [SupportState].
extension SupportStatePatterns on SupportState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SupportLoadingState value)?  loading,TResult Function( SupportUnavailableState value)?  unavailable,TResult Function( SupportLoadedState value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SupportLoadingState() when loading != null:
return loading(_that);case SupportUnavailableState() when unavailable != null:
return unavailable(_that);case SupportLoadedState() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SupportLoadingState value)  loading,required TResult Function( SupportUnavailableState value)  unavailable,required TResult Function( SupportLoadedState value)  loaded,}){
final _that = this;
switch (_that) {
case SupportLoadingState():
return loading(_that);case SupportUnavailableState():
return unavailable(_that);case SupportLoadedState():
return loaded(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SupportLoadingState value)?  loading,TResult? Function( SupportUnavailableState value)?  unavailable,TResult? Function( SupportLoadedState value)?  loaded,}){
final _that = this;
switch (_that) {
case SupportLoadingState() when loading != null:
return loading(_that);case SupportUnavailableState() when unavailable != null:
return unavailable(_that);case SupportLoadedState() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function()?  unavailable,TResult Function( List<SupportProductEntity> tips,  SupportProductEntity? subscription,  SupporterStatusEntity status,  String? selectedTipId,  bool isBusy,  SupportOutcome? outcome)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SupportLoadingState() when loading != null:
return loading();case SupportUnavailableState() when unavailable != null:
return unavailable();case SupportLoadedState() when loaded != null:
return loaded(_that.tips,_that.subscription,_that.status,_that.selectedTipId,_that.isBusy,_that.outcome);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function()  unavailable,required TResult Function( List<SupportProductEntity> tips,  SupportProductEntity? subscription,  SupporterStatusEntity status,  String? selectedTipId,  bool isBusy,  SupportOutcome? outcome)  loaded,}) {final _that = this;
switch (_that) {
case SupportLoadingState():
return loading();case SupportUnavailableState():
return unavailable();case SupportLoadedState():
return loaded(_that.tips,_that.subscription,_that.status,_that.selectedTipId,_that.isBusy,_that.outcome);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function()?  unavailable,TResult? Function( List<SupportProductEntity> tips,  SupportProductEntity? subscription,  SupporterStatusEntity status,  String? selectedTipId,  bool isBusy,  SupportOutcome? outcome)?  loaded,}) {final _that = this;
switch (_that) {
case SupportLoadingState() when loading != null:
return loading();case SupportUnavailableState() when unavailable != null:
return unavailable();case SupportLoadedState() when loaded != null:
return loaded(_that.tips,_that.subscription,_that.status,_that.selectedTipId,_that.isBusy,_that.outcome);case _:
  return null;

}
}

}

/// @nodoc


class SupportLoadingState extends SupportState {
  const SupportLoadingState(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SupportLoadingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SupportState.loading()';
}


}




/// @nodoc


class SupportUnavailableState extends SupportState {
  const SupportUnavailableState(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SupportUnavailableState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SupportState.unavailable()';
}


}




/// @nodoc


class SupportLoadedState extends SupportState {
  const SupportLoadedState({required  List<SupportProductEntity> tips, this.subscription, this.status = const SupporterStatusEntity(), this.selectedTipId, this.isBusy = false, this.outcome}): _tips = tips,super._();
  

/// Ordered by price, lowest first.
 final  List<SupportProductEntity> _tips;
/// Ordered by price, lowest first.
 List<SupportProductEntity> get tips {
  if (_tips is EqualUnmodifiableListView) return _tips;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tips);
}

 final  SupportProductEntity? subscription;
@JsonKey() final  SupporterStatusEntity status;
 final  String? selectedTipId;
/// A purchase or restore is in progress.
@JsonKey() final  bool isBusy;
 final  SupportOutcome? outcome;

/// Create a copy of SupportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupportLoadedStateCopyWith<SupportLoadedState> get copyWith => _$SupportLoadedStateCopyWithImpl<SupportLoadedState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SupportLoadedState&&const DeepCollectionEquality().equals(other.tips, _tips)&&(identical(other.subscription, subscription) || other.subscription == subscription)&&(identical(other.status, status) || other.status == status)&&(identical(other.selectedTipId, selectedTipId) || other.selectedTipId == selectedTipId)&&(identical(other.isBusy, isBusy) || other.isBusy == isBusy)&&(identical(other.outcome, outcome) || other.outcome == outcome));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_tips),subscription,status,selectedTipId,isBusy,outcome);
}

@override
String toString() {
    return 'SupportState.loaded(tips: $tips, subscription: $subscription, status: $status, selectedTipId: $selectedTipId, isBusy: $isBusy, outcome: $outcome)';
}


}

/// @nodoc
abstract mixin class $SupportLoadedStateCopyWith<$Res> implements $SupportStateCopyWith<$Res> {
  factory $SupportLoadedStateCopyWith(SupportLoadedState value, $Res Function(SupportLoadedState) _then) = _$SupportLoadedStateCopyWithImpl;
@useResult
$Res call({
 List<SupportProductEntity> tips, SupportProductEntity? subscription, SupporterStatusEntity status, String? selectedTipId, bool isBusy, SupportOutcome? outcome
});


$SupportProductEntityCopyWith<$Res>? get subscription;$SupporterStatusEntityCopyWith<$Res> get status;

}
/// @nodoc
class _$SupportLoadedStateCopyWithImpl<$Res>
    implements $SupportLoadedStateCopyWith<$Res> {
  _$SupportLoadedStateCopyWithImpl(this._self, this._then);

  final SupportLoadedState _self;
  final $Res Function(SupportLoadedState) _then;

/// Create a copy of SupportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? tips = null,Object? subscription = freezed,Object? status = null,Object? selectedTipId = freezed,Object? isBusy = null,Object? outcome = freezed,}) {
  return _then(SupportLoadedState(
tips: null == tips ? _self._tips : tips // ignore: cast_nullable_to_non_nullable
as List<SupportProductEntity>,subscription: freezed == subscription ? _self.subscription : subscription // ignore: cast_nullable_to_non_nullable
as SupportProductEntity?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SupporterStatusEntity,selectedTipId: freezed == selectedTipId ? _self.selectedTipId : selectedTipId // ignore: cast_nullable_to_non_nullable
as String?,isBusy: null == isBusy ? _self.isBusy : isBusy // ignore: cast_nullable_to_non_nullable
as bool,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as SupportOutcome?,
  ));
}

/// Create a copy of SupportState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SupportProductEntityCopyWith<$Res>? get subscription {
    if (_self.subscription == null) {
    return null;
  }

  return $SupportProductEntityCopyWith<$Res>(_self.subscription!, (value) {
    return _then(_self.copyWith(subscription: value));
  });
}/// Create a copy of SupportState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SupporterStatusEntityCopyWith<$Res> get status {
  
  return $SupporterStatusEntityCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}

// dart format on
