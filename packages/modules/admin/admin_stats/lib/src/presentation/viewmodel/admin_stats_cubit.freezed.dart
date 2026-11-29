// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_stats_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminStatsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminStatsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdminStatsState()';
}


}

/// @nodoc
class $AdminStatsStateCopyWith<$Res>  {
$AdminStatsStateCopyWith(AdminStatsState _, $Res Function(AdminStatsState) __);
}


/// Adds pattern-matching-related methods to [AdminStatsState].
extension AdminStatsStatePatterns on AdminStatsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AdminStatsLoadingState value)?  loading,TResult Function( AdminStatsLoadedState value)?  loaded,TResult Function( AdminStatsErrorState value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AdminStatsLoadingState() when loading != null:
return loading(_that);case AdminStatsLoadedState() when loaded != null:
return loaded(_that);case AdminStatsErrorState() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AdminStatsLoadingState value)  loading,required TResult Function( AdminStatsLoadedState value)  loaded,required TResult Function( AdminStatsErrorState value)  error,}){
final _that = this;
switch (_that) {
case AdminStatsLoadingState():
return loading(_that);case AdminStatsLoadedState():
return loaded(_that);case AdminStatsErrorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AdminStatsLoadingState value)?  loading,TResult? Function( AdminStatsLoadedState value)?  loaded,TResult? Function( AdminStatsErrorState value)?  error,}){
final _that = this;
switch (_that) {
case AdminStatsLoadingState() when loading != null:
return loading(_that);case AdminStatsLoadedState() when loaded != null:
return loaded(_that);case AdminStatsErrorState() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( GlobalStatsEntity allTime,  AdminStatsRange range,  AdminStatsDailyStatus dailyStatus,  List<DailyGlobalStatsEntity> days)?  loaded,TResult Function()?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AdminStatsLoadingState() when loading != null:
return loading();case AdminStatsLoadedState() when loaded != null:
return loaded(_that.allTime,_that.range,_that.dailyStatus,_that.days);case AdminStatsErrorState() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( GlobalStatsEntity allTime,  AdminStatsRange range,  AdminStatsDailyStatus dailyStatus,  List<DailyGlobalStatsEntity> days)  loaded,required TResult Function()  error,}) {final _that = this;
switch (_that) {
case AdminStatsLoadingState():
return loading();case AdminStatsLoadedState():
return loaded(_that.allTime,_that.range,_that.dailyStatus,_that.days);case AdminStatsErrorState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( GlobalStatsEntity allTime,  AdminStatsRange range,  AdminStatsDailyStatus dailyStatus,  List<DailyGlobalStatsEntity> days)?  loaded,TResult? Function()?  error,}) {final _that = this;
switch (_that) {
case AdminStatsLoadingState() when loading != null:
return loading();case AdminStatsLoadedState() when loaded != null:
return loaded(_that.allTime,_that.range,_that.dailyStatus,_that.days);case AdminStatsErrorState() when error != null:
return error();case _:
  return null;

}
}

}

/// @nodoc


class AdminStatsLoadingState extends AdminStatsState {
  const AdminStatsLoadingState(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminStatsLoadingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdminStatsState.loading()';
}


}




/// @nodoc


class AdminStatsLoadedState extends AdminStatsState {
  const AdminStatsLoadedState({required this.allTime, required this.range, this.dailyStatus = AdminStatsDailyStatus.loading,  List<DailyGlobalStatsEntity> days = const []}): _days = days,super._();
  

 final  GlobalStatsEntity allTime;
 final  AdminStatsRange range;
@JsonKey() final  AdminStatsDailyStatus dailyStatus;
 final  List<DailyGlobalStatsEntity> _days;
@JsonKey() List<DailyGlobalStatsEntity> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}


/// Create a copy of AdminStatsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminStatsLoadedStateCopyWith<AdminStatsLoadedState> get copyWith => _$AdminStatsLoadedStateCopyWithImpl<AdminStatsLoadedState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminStatsLoadedState&&(identical(other.allTime, allTime) || other.allTime == allTime)&&(identical(other.range, range) || other.range == range)&&(identical(other.dailyStatus, dailyStatus) || other.dailyStatus == dailyStatus)&&const DeepCollectionEquality().equals(other.days, _days));
}


@override
int get hashCode {
    return Object.hash(runtimeType,allTime,range,dailyStatus,const DeepCollectionEquality().hash(_days));
}

@override
String toString() {
    return 'AdminStatsState.loaded(allTime: $allTime, range: $range, dailyStatus: $dailyStatus, days: $days)';
}


}

/// @nodoc
abstract mixin class $AdminStatsLoadedStateCopyWith<$Res> implements $AdminStatsStateCopyWith<$Res> {
  factory $AdminStatsLoadedStateCopyWith(AdminStatsLoadedState value, $Res Function(AdminStatsLoadedState) _then) = _$AdminStatsLoadedStateCopyWithImpl;
@useResult
$Res call({
 GlobalStatsEntity allTime, AdminStatsRange range, AdminStatsDailyStatus dailyStatus, List<DailyGlobalStatsEntity> days
});


$GlobalStatsEntityCopyWith<$Res> get allTime;

}
/// @nodoc
class _$AdminStatsLoadedStateCopyWithImpl<$Res>
    implements $AdminStatsLoadedStateCopyWith<$Res> {
  _$AdminStatsLoadedStateCopyWithImpl(this._self, this._then);

  final AdminStatsLoadedState _self;
  final $Res Function(AdminStatsLoadedState) _then;

/// Create a copy of AdminStatsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? allTime = null,Object? range = null,Object? dailyStatus = null,Object? days = null,}) {
  return _then(AdminStatsLoadedState(
allTime: null == allTime ? _self.allTime : allTime // ignore: cast_nullable_to_non_nullable
as GlobalStatsEntity,range: null == range ? _self.range : range // ignore: cast_nullable_to_non_nullable
as AdminStatsRange,dailyStatus: null == dailyStatus ? _self.dailyStatus : dailyStatus // ignore: cast_nullable_to_non_nullable
as AdminStatsDailyStatus,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<DailyGlobalStatsEntity>,
  ));
}

/// Create a copy of AdminStatsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GlobalStatsEntityCopyWith<$Res> get allTime {
  
  return $GlobalStatsEntityCopyWith<$Res>(_self.allTime, (value) {
    return _then(_self.copyWith(allTime: value));
  });
}
}

/// @nodoc


class AdminStatsErrorState extends AdminStatsState {
  const AdminStatsErrorState(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminStatsErrorState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdminStatsState.error()';
}


}




// dart format on
