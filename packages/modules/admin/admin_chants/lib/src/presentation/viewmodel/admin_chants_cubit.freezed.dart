// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_chants_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminChantsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminChantsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdminChantsState()';
}


}

/// @nodoc
class $AdminChantsStateCopyWith<$Res>  {
$AdminChantsStateCopyWith(AdminChantsState _, $Res Function(AdminChantsState) __);
}


/// Adds pattern-matching-related methods to [AdminChantsState].
extension AdminChantsStatePatterns on AdminChantsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AdminChantsLoadingState value)?  loading,TResult Function( AdminChantsLoadedState value)?  loaded,TResult Function( AdminChantsErrorState value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AdminChantsLoadingState() when loading != null:
return loading(_that);case AdminChantsLoadedState() when loaded != null:
return loaded(_that);case AdminChantsErrorState() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AdminChantsLoadingState value)  loading,required TResult Function( AdminChantsLoadedState value)  loaded,required TResult Function( AdminChantsErrorState value)  error,}){
final _that = this;
switch (_that) {
case AdminChantsLoadingState():
return loading(_that);case AdminChantsLoadedState():
return loaded(_that);case AdminChantsErrorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AdminChantsLoadingState value)?  loading,TResult? Function( AdminChantsLoadedState value)?  loaded,TResult? Function( AdminChantsErrorState value)?  error,}){
final _that = this;
switch (_that) {
case AdminChantsLoadingState() when loading != null:
return loading(_that);case AdminChantsLoadedState() when loaded != null:
return loaded(_that);case AdminChantsErrorState() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<AdminChantEntity> chants,  bool saving,  bool saveFailed)?  loaded,TResult Function()?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AdminChantsLoadingState() when loading != null:
return loading();case AdminChantsLoadedState() when loaded != null:
return loaded(_that.chants,_that.saving,_that.saveFailed);case AdminChantsErrorState() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<AdminChantEntity> chants,  bool saving,  bool saveFailed)  loaded,required TResult Function()  error,}) {final _that = this;
switch (_that) {
case AdminChantsLoadingState():
return loading();case AdminChantsLoadedState():
return loaded(_that.chants,_that.saving,_that.saveFailed);case AdminChantsErrorState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<AdminChantEntity> chants,  bool saving,  bool saveFailed)?  loaded,TResult? Function()?  error,}) {final _that = this;
switch (_that) {
case AdminChantsLoadingState() when loading != null:
return loading();case AdminChantsLoadedState() when loaded != null:
return loaded(_that.chants,_that.saving,_that.saveFailed);case AdminChantsErrorState() when error != null:
return error();case _:
  return null;

}
}

}

/// @nodoc


class AdminChantsLoadingState extends AdminChantsState {
  const AdminChantsLoadingState(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminChantsLoadingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdminChantsState.loading()';
}


}




/// @nodoc


class AdminChantsLoadedState extends AdminChantsState {
  const AdminChantsLoadedState({required  List<AdminChantEntity> chants, this.saving = false, this.saveFailed = false}): _chants = chants,super._();
  

 final  List<AdminChantEntity> _chants;
 List<AdminChantEntity> get chants {
  if (_chants is EqualUnmodifiableListView) return _chants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chants);
}

@JsonKey() final  bool saving;
@JsonKey() final  bool saveFailed;

/// Create a copy of AdminChantsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminChantsLoadedStateCopyWith<AdminChantsLoadedState> get copyWith => _$AdminChantsLoadedStateCopyWithImpl<AdminChantsLoadedState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminChantsLoadedState&&const DeepCollectionEquality().equals(other.chants, _chants)&&(identical(other.saving, saving) || other.saving == saving)&&(identical(other.saveFailed, saveFailed) || other.saveFailed == saveFailed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_chants),saving,saveFailed);
}

@override
String toString() {
    return 'AdminChantsState.loaded(chants: $chants, saving: $saving, saveFailed: $saveFailed)';
}


}

/// @nodoc
abstract mixin class $AdminChantsLoadedStateCopyWith<$Res> implements $AdminChantsStateCopyWith<$Res> {
  factory $AdminChantsLoadedStateCopyWith(AdminChantsLoadedState value, $Res Function(AdminChantsLoadedState) _then) = _$AdminChantsLoadedStateCopyWithImpl;
@useResult
$Res call({
 List<AdminChantEntity> chants, bool saving, bool saveFailed
});




}
/// @nodoc
class _$AdminChantsLoadedStateCopyWithImpl<$Res>
    implements $AdminChantsLoadedStateCopyWith<$Res> {
  _$AdminChantsLoadedStateCopyWithImpl(this._self, this._then);

  final AdminChantsLoadedState _self;
  final $Res Function(AdminChantsLoadedState) _then;

/// Create a copy of AdminChantsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chants = null,Object? saving = null,Object? saveFailed = null,}) {
  return _then(AdminChantsLoadedState(
chants: null == chants ? _self._chants : chants // ignore: cast_nullable_to_non_nullable
as List<AdminChantEntity>,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,saveFailed: null == saveFailed ? _self.saveFailed : saveFailed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class AdminChantsErrorState extends AdminChantsState {
  const AdminChantsErrorState(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminChantsErrorState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdminChantsState.error()';
}


}




// dart format on
