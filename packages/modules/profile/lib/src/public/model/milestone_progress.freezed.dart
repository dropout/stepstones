// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'milestone_progress.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MilestoneProgress {

 int get completedDaysCount; int get targetDaysCount;
/// Create a copy of MilestoneProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MilestoneProgressCopyWith<MilestoneProgress> get copyWith => _$MilestoneProgressCopyWithImpl<MilestoneProgress>(this as MilestoneProgress, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MilestoneProgress;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MilestoneProgress&&(identical(other.completedDaysCount, _this.completedDaysCount) || other.completedDaysCount == _this.completedDaysCount)&&(identical(other.targetDaysCount, _this.targetDaysCount) || other.targetDaysCount == _this.targetDaysCount));
}


@override
int get hashCode {
  final _this = this as MilestoneProgress;
  return Object.hash(runtimeType,_this.completedDaysCount,_this.targetDaysCount);
}

@override
String toString() {
  final _this = this as MilestoneProgress;
  return 'MilestoneProgress(completedDaysCount: ${_this.completedDaysCount}, targetDaysCount: ${_this.targetDaysCount})';
}


}

/// @nodoc
abstract mixin class $MilestoneProgressCopyWith<$Res>  {
  factory $MilestoneProgressCopyWith(MilestoneProgress value, $Res Function(MilestoneProgress) _then) = _$MilestoneProgressCopyWithImpl;
@useResult
$Res call({
 int completedDaysCount, int targetDaysCount
});




}
/// @nodoc
class _$MilestoneProgressCopyWithImpl<$Res>
    implements $MilestoneProgressCopyWith<$Res> {
  _$MilestoneProgressCopyWithImpl(this._self, this._then);

  final MilestoneProgress _self;
  final $Res Function(MilestoneProgress) _then;

/// Create a copy of MilestoneProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? completedDaysCount = null,Object? targetDaysCount = null,}) {
  return _then(MilestoneProgress(
completedDaysCount: null == completedDaysCount ? _self.completedDaysCount : completedDaysCount // ignore: cast_nullable_to_non_nullable
as int,targetDaysCount: null == targetDaysCount ? _self.targetDaysCount : targetDaysCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MilestoneProgress].
extension MilestoneProgressPatterns on MilestoneProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MilestoneProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MilestoneProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MilestoneProgress value)  $default,){
final _that = this;
switch (_that) {
case _MilestoneProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MilestoneProgress value)?  $default,){
final _that = this;
switch (_that) {
case _MilestoneProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int completedDaysCount,  int targetDaysCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MilestoneProgress() when $default != null:
return $default(_that.completedDaysCount,_that.targetDaysCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int completedDaysCount,  int targetDaysCount)  $default,) {final _that = this;
switch (_that) {
case _MilestoneProgress():
return $default(_that.completedDaysCount,_that.targetDaysCount);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int completedDaysCount,  int targetDaysCount)?  $default,) {final _that = this;
switch (_that) {
case _MilestoneProgress() when $default != null:
return $default(_that.completedDaysCount,_that.targetDaysCount);case _:
  return null;

}
}

}

/// @nodoc


class _MilestoneProgress extends MilestoneProgress {
  const _MilestoneProgress({this.completedDaysCount = 0, this.targetDaysCount = 7}): super._();
  

@override@JsonKey() final  int completedDaysCount;
@override@JsonKey() final  int targetDaysCount;

/// Create a copy of MilestoneProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MilestoneProgressCopyWith<_MilestoneProgress> get copyWith => __$MilestoneProgressCopyWithImpl<_MilestoneProgress>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MilestoneProgress&&(identical(other.completedDaysCount, completedDaysCount) || other.completedDaysCount == completedDaysCount)&&(identical(other.targetDaysCount, targetDaysCount) || other.targetDaysCount == targetDaysCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,completedDaysCount,targetDaysCount);
}

@override
String toString() {
    return 'MilestoneProgress(completedDaysCount: $completedDaysCount, targetDaysCount: $targetDaysCount)';
}


}

/// @nodoc
abstract mixin class _$MilestoneProgressCopyWith<$Res> implements $MilestoneProgressCopyWith<$Res> {
  factory _$MilestoneProgressCopyWith(_MilestoneProgress value, $Res Function(_MilestoneProgress) _then) = __$MilestoneProgressCopyWithImpl;
@override @useResult
$Res call({
 int completedDaysCount, int targetDaysCount
});




}
/// @nodoc
class __$MilestoneProgressCopyWithImpl<$Res>
    implements _$MilestoneProgressCopyWith<$Res> {
  __$MilestoneProgressCopyWithImpl(this._self, this._then);

  final _MilestoneProgress _self;
  final $Res Function(_MilestoneProgress) _then;

/// Create a copy of MilestoneProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? completedDaysCount = null,Object? targetDaysCount = null,}) {
  return _then(_MilestoneProgress(
completedDaysCount: null == completedDaysCount ? _self.completedDaysCount : completedDaysCount // ignore: cast_nullable_to_non_nullable
as int,targetDaysCount: null == targetDaysCount ? _self.targetDaysCount : targetDaysCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
