// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chanting_state_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChantingStateEntity {

 List<ChantPlaylistItemEntity> get playlist; CachingProgressEntity get cachingProgress; List<ChantLocalResourcesEntity> get chantResources; ChantPlaybackStateEntity get playbackState; Duration get elapsedTime; ProcessingState get loadingState; ChantTrackEntity? get mediaItem; Duration get outputLatency; int get activeLineIndex; ProcessingState get lyricsLoadingState; LyricsDocumentEntity? get lyricsDocument; DateTime? get startTime; DateTime? get endTime; Duration get elapsedSessionTime; List<String> get completedChantIds; Duration get completedChantsElapsedTime; DateTime? get lastChantCompletedAt;
/// Create a copy of ChantingStateEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChantingStateEntityCopyWith<ChantingStateEntity> get copyWith => _$ChantingStateEntityCopyWithImpl<ChantingStateEntity>(this as ChantingStateEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChantingStateEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChantingStateEntity&&const DeepCollectionEquality().equals(other.playlist, _this.playlist)&&(identical(other.cachingProgress, _this.cachingProgress) || other.cachingProgress == _this.cachingProgress)&&const DeepCollectionEquality().equals(other.chantResources, _this.chantResources)&&(identical(other.playbackState, _this.playbackState) || other.playbackState == _this.playbackState)&&(identical(other.elapsedTime, _this.elapsedTime) || other.elapsedTime == _this.elapsedTime)&&(identical(other.loadingState, _this.loadingState) || other.loadingState == _this.loadingState)&&(identical(other.mediaItem, _this.mediaItem) || other.mediaItem == _this.mediaItem)&&(identical(other.outputLatency, _this.outputLatency) || other.outputLatency == _this.outputLatency)&&(identical(other.activeLineIndex, _this.activeLineIndex) || other.activeLineIndex == _this.activeLineIndex)&&(identical(other.lyricsLoadingState, _this.lyricsLoadingState) || other.lyricsLoadingState == _this.lyricsLoadingState)&&(identical(other.lyricsDocument, _this.lyricsDocument) || other.lyricsDocument == _this.lyricsDocument)&&(identical(other.startTime, _this.startTime) || other.startTime == _this.startTime)&&(identical(other.endTime, _this.endTime) || other.endTime == _this.endTime)&&(identical(other.elapsedSessionTime, _this.elapsedSessionTime) || other.elapsedSessionTime == _this.elapsedSessionTime)&&const DeepCollectionEquality().equals(other.completedChantIds, _this.completedChantIds)&&(identical(other.completedChantsElapsedTime, _this.completedChantsElapsedTime) || other.completedChantsElapsedTime == _this.completedChantsElapsedTime)&&(identical(other.lastChantCompletedAt, _this.lastChantCompletedAt) || other.lastChantCompletedAt == _this.lastChantCompletedAt));
}


@override
int get hashCode {
  final _this = this as ChantingStateEntity;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.playlist),_this.cachingProgress,const DeepCollectionEquality().hash(_this.chantResources),_this.playbackState,_this.elapsedTime,_this.loadingState,_this.mediaItem,_this.outputLatency,_this.activeLineIndex,_this.lyricsLoadingState,_this.lyricsDocument,_this.startTime,_this.endTime,_this.elapsedSessionTime,const DeepCollectionEquality().hash(_this.completedChantIds),_this.completedChantsElapsedTime,_this.lastChantCompletedAt);
}

@override
String toString() {
  final _this = this as ChantingStateEntity;
  return 'ChantingStateEntity(playlist: ${_this.playlist}, cachingProgress: ${_this.cachingProgress}, chantResources: ${_this.chantResources}, playbackState: ${_this.playbackState}, elapsedTime: ${_this.elapsedTime}, loadingState: ${_this.loadingState}, mediaItem: ${_this.mediaItem}, outputLatency: ${_this.outputLatency}, activeLineIndex: ${_this.activeLineIndex}, lyricsLoadingState: ${_this.lyricsLoadingState}, lyricsDocument: ${_this.lyricsDocument}, startTime: ${_this.startTime}, endTime: ${_this.endTime}, elapsedSessionTime: ${_this.elapsedSessionTime}, completedChantIds: ${_this.completedChantIds}, completedChantsElapsedTime: ${_this.completedChantsElapsedTime}, lastChantCompletedAt: ${_this.lastChantCompletedAt})';
}


}

/// @nodoc
abstract mixin class $ChantingStateEntityCopyWith<$Res>  {
  factory $ChantingStateEntityCopyWith(ChantingStateEntity value, $Res Function(ChantingStateEntity) _then) = _$ChantingStateEntityCopyWithImpl;
@useResult
$Res call({
 List<ChantPlaylistItemEntity> playlist, CachingProgressEntity cachingProgress, List<ChantLocalResourcesEntity> chantResources, ChantPlaybackStateEntity playbackState, Duration elapsedTime, ProcessingState loadingState, ChantTrackEntity? mediaItem, Duration outputLatency, int activeLineIndex, ProcessingState lyricsLoadingState, LyricsDocumentEntity? lyricsDocument, DateTime? startTime, DateTime? endTime, Duration elapsedSessionTime, List<String> completedChantIds, Duration completedChantsElapsedTime, DateTime? lastChantCompletedAt
});


$CachingProgressEntityCopyWith<$Res> get cachingProgress;$ChantPlaybackStateEntityCopyWith<$Res> get playbackState;$ChantTrackEntityCopyWith<$Res>? get mediaItem;$LyricsDocumentEntityCopyWith<$Res>? get lyricsDocument;

}
/// @nodoc
class _$ChantingStateEntityCopyWithImpl<$Res>
    implements $ChantingStateEntityCopyWith<$Res> {
  _$ChantingStateEntityCopyWithImpl(this._self, this._then);

  final ChantingStateEntity _self;
  final $Res Function(ChantingStateEntity) _then;

/// Create a copy of ChantingStateEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? playlist = null,Object? cachingProgress = null,Object? chantResources = null,Object? playbackState = null,Object? elapsedTime = null,Object? loadingState = null,Object? mediaItem = freezed,Object? outputLatency = null,Object? activeLineIndex = null,Object? lyricsLoadingState = null,Object? lyricsDocument = freezed,Object? startTime = freezed,Object? endTime = freezed,Object? elapsedSessionTime = null,Object? completedChantIds = null,Object? completedChantsElapsedTime = null,Object? lastChantCompletedAt = freezed,}) {
  return _then(ChantingStateEntity(
playlist: null == playlist ? _self.playlist : playlist // ignore: cast_nullable_to_non_nullable
as List<ChantPlaylistItemEntity>,cachingProgress: null == cachingProgress ? _self.cachingProgress : cachingProgress // ignore: cast_nullable_to_non_nullable
as CachingProgressEntity,chantResources: null == chantResources ? _self.chantResources : chantResources // ignore: cast_nullable_to_non_nullable
as List<ChantLocalResourcesEntity>,playbackState: null == playbackState ? _self.playbackState : playbackState // ignore: cast_nullable_to_non_nullable
as ChantPlaybackStateEntity,elapsedTime: null == elapsedTime ? _self.elapsedTime : elapsedTime // ignore: cast_nullable_to_non_nullable
as Duration,loadingState: null == loadingState ? _self.loadingState : loadingState // ignore: cast_nullable_to_non_nullable
as ProcessingState,mediaItem: freezed == mediaItem ? _self.mediaItem : mediaItem // ignore: cast_nullable_to_non_nullable
as ChantTrackEntity?,outputLatency: null == outputLatency ? _self.outputLatency : outputLatency // ignore: cast_nullable_to_non_nullable
as Duration,activeLineIndex: null == activeLineIndex ? _self.activeLineIndex : activeLineIndex // ignore: cast_nullable_to_non_nullable
as int,lyricsLoadingState: null == lyricsLoadingState ? _self.lyricsLoadingState : lyricsLoadingState // ignore: cast_nullable_to_non_nullable
as ProcessingState,lyricsDocument: freezed == lyricsDocument ? _self.lyricsDocument : lyricsDocument // ignore: cast_nullable_to_non_nullable
as LyricsDocumentEntity?,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as DateTime?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime?,elapsedSessionTime: null == elapsedSessionTime ? _self.elapsedSessionTime : elapsedSessionTime // ignore: cast_nullable_to_non_nullable
as Duration,completedChantIds: null == completedChantIds ? _self.completedChantIds : completedChantIds // ignore: cast_nullable_to_non_nullable
as List<String>,completedChantsElapsedTime: null == completedChantsElapsedTime ? _self.completedChantsElapsedTime : completedChantsElapsedTime // ignore: cast_nullable_to_non_nullable
as Duration,lastChantCompletedAt: freezed == lastChantCompletedAt ? _self.lastChantCompletedAt : lastChantCompletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of ChantingStateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CachingProgressEntityCopyWith<$Res> get cachingProgress {
  
  return $CachingProgressEntityCopyWith<$Res>(_self.cachingProgress, (value) {
    return _then(_self.copyWith(cachingProgress: value));
  });
}/// Create a copy of ChantingStateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChantPlaybackStateEntityCopyWith<$Res> get playbackState {
  
  return $ChantPlaybackStateEntityCopyWith<$Res>(_self.playbackState, (value) {
    return _then(_self.copyWith(playbackState: value));
  });
}/// Create a copy of ChantingStateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChantTrackEntityCopyWith<$Res>? get mediaItem {
    if (_self.mediaItem == null) {
    return null;
  }

  return $ChantTrackEntityCopyWith<$Res>(_self.mediaItem!, (value) {
    return _then(_self.copyWith(mediaItem: value));
  });
}/// Create a copy of ChantingStateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LyricsDocumentEntityCopyWith<$Res>? get lyricsDocument {
    if (_self.lyricsDocument == null) {
    return null;
  }

  return $LyricsDocumentEntityCopyWith<$Res>(_self.lyricsDocument!, (value) {
    return _then(_self.copyWith(lyricsDocument: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChantingStateEntity].
extension ChantingStateEntityPatterns on ChantingStateEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChantingStateEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChantingStateEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChantingStateEntity value)  $default,){
final _that = this;
switch (_that) {
case _ChantingStateEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChantingStateEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ChantingStateEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ChantPlaylistItemEntity> playlist,  CachingProgressEntity cachingProgress,  List<ChantLocalResourcesEntity> chantResources,  ChantPlaybackStateEntity playbackState,  Duration elapsedTime,  ProcessingState loadingState,  ChantTrackEntity? mediaItem,  Duration outputLatency,  int activeLineIndex,  ProcessingState lyricsLoadingState,  LyricsDocumentEntity? lyricsDocument,  DateTime? startTime,  DateTime? endTime,  Duration elapsedSessionTime,  List<String> completedChantIds,  Duration completedChantsElapsedTime,  DateTime? lastChantCompletedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChantingStateEntity() when $default != null:
return $default(_that.playlist,_that.cachingProgress,_that.chantResources,_that.playbackState,_that.elapsedTime,_that.loadingState,_that.mediaItem,_that.outputLatency,_that.activeLineIndex,_that.lyricsLoadingState,_that.lyricsDocument,_that.startTime,_that.endTime,_that.elapsedSessionTime,_that.completedChantIds,_that.completedChantsElapsedTime,_that.lastChantCompletedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ChantPlaylistItemEntity> playlist,  CachingProgressEntity cachingProgress,  List<ChantLocalResourcesEntity> chantResources,  ChantPlaybackStateEntity playbackState,  Duration elapsedTime,  ProcessingState loadingState,  ChantTrackEntity? mediaItem,  Duration outputLatency,  int activeLineIndex,  ProcessingState lyricsLoadingState,  LyricsDocumentEntity? lyricsDocument,  DateTime? startTime,  DateTime? endTime,  Duration elapsedSessionTime,  List<String> completedChantIds,  Duration completedChantsElapsedTime,  DateTime? lastChantCompletedAt)  $default,) {final _that = this;
switch (_that) {
case _ChantingStateEntity():
return $default(_that.playlist,_that.cachingProgress,_that.chantResources,_that.playbackState,_that.elapsedTime,_that.loadingState,_that.mediaItem,_that.outputLatency,_that.activeLineIndex,_that.lyricsLoadingState,_that.lyricsDocument,_that.startTime,_that.endTime,_that.elapsedSessionTime,_that.completedChantIds,_that.completedChantsElapsedTime,_that.lastChantCompletedAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ChantPlaylistItemEntity> playlist,  CachingProgressEntity cachingProgress,  List<ChantLocalResourcesEntity> chantResources,  ChantPlaybackStateEntity playbackState,  Duration elapsedTime,  ProcessingState loadingState,  ChantTrackEntity? mediaItem,  Duration outputLatency,  int activeLineIndex,  ProcessingState lyricsLoadingState,  LyricsDocumentEntity? lyricsDocument,  DateTime? startTime,  DateTime? endTime,  Duration elapsedSessionTime,  List<String> completedChantIds,  Duration completedChantsElapsedTime,  DateTime? lastChantCompletedAt)?  $default,) {final _that = this;
switch (_that) {
case _ChantingStateEntity() when $default != null:
return $default(_that.playlist,_that.cachingProgress,_that.chantResources,_that.playbackState,_that.elapsedTime,_that.loadingState,_that.mediaItem,_that.outputLatency,_that.activeLineIndex,_that.lyricsLoadingState,_that.lyricsDocument,_that.startTime,_that.endTime,_that.elapsedSessionTime,_that.completedChantIds,_that.completedChantsElapsedTime,_that.lastChantCompletedAt);case _:
  return null;

}
}

}

/// @nodoc


class _ChantingStateEntity extends ChantingStateEntity {
  const _ChantingStateEntity({ List<ChantPlaylistItemEntity> playlist = const [], this.cachingProgress = const CachingProgressEntity(),  List<ChantLocalResourcesEntity> chantResources = const [], required this.playbackState, this.elapsedTime = Duration.zero, this.loadingState = ProcessingState.processing, this.mediaItem, this.outputLatency = Duration.zero, this.activeLineIndex = 0, this.lyricsLoadingState = ProcessingState.processing, this.lyricsDocument, this.startTime, this.endTime, this.elapsedSessionTime = Duration.zero,  List<String> completedChantIds = const [], this.completedChantsElapsedTime = Duration.zero, this.lastChantCompletedAt}): _playlist = playlist,_chantResources = chantResources,_completedChantIds = completedChantIds,super._();
  

 final  List<ChantPlaylistItemEntity> _playlist;
@override@JsonKey() List<ChantPlaylistItemEntity> get playlist {
  if (_playlist is EqualUnmodifiableListView) return _playlist;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_playlist);
}

@override@JsonKey() final  CachingProgressEntity cachingProgress;
 final  List<ChantLocalResourcesEntity> _chantResources;
@override@JsonKey() List<ChantLocalResourcesEntity> get chantResources {
  if (_chantResources is EqualUnmodifiableListView) return _chantResources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chantResources);
}

@override final  ChantPlaybackStateEntity playbackState;
@override@JsonKey() final  Duration elapsedTime;
@override@JsonKey() final  ProcessingState loadingState;
@override final  ChantTrackEntity? mediaItem;
@override@JsonKey() final  Duration outputLatency;
@override@JsonKey() final  int activeLineIndex;
@override@JsonKey() final  ProcessingState lyricsLoadingState;
@override final  LyricsDocumentEntity? lyricsDocument;
@override final  DateTime? startTime;
@override final  DateTime? endTime;
@override@JsonKey() final  Duration elapsedSessionTime;
 final  List<String> _completedChantIds;
@override@JsonKey() List<String> get completedChantIds {
  if (_completedChantIds is EqualUnmodifiableListView) return _completedChantIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_completedChantIds);
}

@override@JsonKey() final  Duration completedChantsElapsedTime;
@override final  DateTime? lastChantCompletedAt;

/// Create a copy of ChantingStateEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChantingStateEntityCopyWith<_ChantingStateEntity> get copyWith => __$ChantingStateEntityCopyWithImpl<_ChantingStateEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChantingStateEntity&&const DeepCollectionEquality().equals(other.playlist, _playlist)&&(identical(other.cachingProgress, cachingProgress) || other.cachingProgress == cachingProgress)&&const DeepCollectionEquality().equals(other.chantResources, _chantResources)&&(identical(other.playbackState, playbackState) || other.playbackState == playbackState)&&(identical(other.elapsedTime, elapsedTime) || other.elapsedTime == elapsedTime)&&(identical(other.loadingState, loadingState) || other.loadingState == loadingState)&&(identical(other.mediaItem, mediaItem) || other.mediaItem == mediaItem)&&(identical(other.outputLatency, outputLatency) || other.outputLatency == outputLatency)&&(identical(other.activeLineIndex, activeLineIndex) || other.activeLineIndex == activeLineIndex)&&(identical(other.lyricsLoadingState, lyricsLoadingState) || other.lyricsLoadingState == lyricsLoadingState)&&(identical(other.lyricsDocument, lyricsDocument) || other.lyricsDocument == lyricsDocument)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.elapsedSessionTime, elapsedSessionTime) || other.elapsedSessionTime == elapsedSessionTime)&&const DeepCollectionEquality().equals(other.completedChantIds, _completedChantIds)&&(identical(other.completedChantsElapsedTime, completedChantsElapsedTime) || other.completedChantsElapsedTime == completedChantsElapsedTime)&&(identical(other.lastChantCompletedAt, lastChantCompletedAt) || other.lastChantCompletedAt == lastChantCompletedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_playlist),cachingProgress,const DeepCollectionEquality().hash(_chantResources),playbackState,elapsedTime,loadingState,mediaItem,outputLatency,activeLineIndex,lyricsLoadingState,lyricsDocument,startTime,endTime,elapsedSessionTime,const DeepCollectionEquality().hash(_completedChantIds),completedChantsElapsedTime,lastChantCompletedAt);
}

@override
String toString() {
    return 'ChantingStateEntity(playlist: $playlist, cachingProgress: $cachingProgress, chantResources: $chantResources, playbackState: $playbackState, elapsedTime: $elapsedTime, loadingState: $loadingState, mediaItem: $mediaItem, outputLatency: $outputLatency, activeLineIndex: $activeLineIndex, lyricsLoadingState: $lyricsLoadingState, lyricsDocument: $lyricsDocument, startTime: $startTime, endTime: $endTime, elapsedSessionTime: $elapsedSessionTime, completedChantIds: $completedChantIds, completedChantsElapsedTime: $completedChantsElapsedTime, lastChantCompletedAt: $lastChantCompletedAt)';
}


}

/// @nodoc
abstract mixin class _$ChantingStateEntityCopyWith<$Res> implements $ChantingStateEntityCopyWith<$Res> {
  factory _$ChantingStateEntityCopyWith(_ChantingStateEntity value, $Res Function(_ChantingStateEntity) _then) = __$ChantingStateEntityCopyWithImpl;
@override @useResult
$Res call({
 List<ChantPlaylistItemEntity> playlist, CachingProgressEntity cachingProgress, List<ChantLocalResourcesEntity> chantResources, ChantPlaybackStateEntity playbackState, Duration elapsedTime, ProcessingState loadingState, ChantTrackEntity? mediaItem, Duration outputLatency, int activeLineIndex, ProcessingState lyricsLoadingState, LyricsDocumentEntity? lyricsDocument, DateTime? startTime, DateTime? endTime, Duration elapsedSessionTime, List<String> completedChantIds, Duration completedChantsElapsedTime, DateTime? lastChantCompletedAt
});


@override $CachingProgressEntityCopyWith<$Res> get cachingProgress;@override $ChantPlaybackStateEntityCopyWith<$Res> get playbackState;@override $ChantTrackEntityCopyWith<$Res>? get mediaItem;@override $LyricsDocumentEntityCopyWith<$Res>? get lyricsDocument;

}
/// @nodoc
class __$ChantingStateEntityCopyWithImpl<$Res>
    implements _$ChantingStateEntityCopyWith<$Res> {
  __$ChantingStateEntityCopyWithImpl(this._self, this._then);

  final _ChantingStateEntity _self;
  final $Res Function(_ChantingStateEntity) _then;

/// Create a copy of ChantingStateEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? playlist = null,Object? cachingProgress = null,Object? chantResources = null,Object? playbackState = null,Object? elapsedTime = null,Object? loadingState = null,Object? mediaItem = freezed,Object? outputLatency = null,Object? activeLineIndex = null,Object? lyricsLoadingState = null,Object? lyricsDocument = freezed,Object? startTime = freezed,Object? endTime = freezed,Object? elapsedSessionTime = null,Object? completedChantIds = null,Object? completedChantsElapsedTime = null,Object? lastChantCompletedAt = freezed,}) {
  return _then(_ChantingStateEntity(
playlist: null == playlist ? _self._playlist : playlist // ignore: cast_nullable_to_non_nullable
as List<ChantPlaylistItemEntity>,cachingProgress: null == cachingProgress ? _self.cachingProgress : cachingProgress // ignore: cast_nullable_to_non_nullable
as CachingProgressEntity,chantResources: null == chantResources ? _self._chantResources : chantResources // ignore: cast_nullable_to_non_nullable
as List<ChantLocalResourcesEntity>,playbackState: null == playbackState ? _self.playbackState : playbackState // ignore: cast_nullable_to_non_nullable
as ChantPlaybackStateEntity,elapsedTime: null == elapsedTime ? _self.elapsedTime : elapsedTime // ignore: cast_nullable_to_non_nullable
as Duration,loadingState: null == loadingState ? _self.loadingState : loadingState // ignore: cast_nullable_to_non_nullable
as ProcessingState,mediaItem: freezed == mediaItem ? _self.mediaItem : mediaItem // ignore: cast_nullable_to_non_nullable
as ChantTrackEntity?,outputLatency: null == outputLatency ? _self.outputLatency : outputLatency // ignore: cast_nullable_to_non_nullable
as Duration,activeLineIndex: null == activeLineIndex ? _self.activeLineIndex : activeLineIndex // ignore: cast_nullable_to_non_nullable
as int,lyricsLoadingState: null == lyricsLoadingState ? _self.lyricsLoadingState : lyricsLoadingState // ignore: cast_nullable_to_non_nullable
as ProcessingState,lyricsDocument: freezed == lyricsDocument ? _self.lyricsDocument : lyricsDocument // ignore: cast_nullable_to_non_nullable
as LyricsDocumentEntity?,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as DateTime?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime?,elapsedSessionTime: null == elapsedSessionTime ? _self.elapsedSessionTime : elapsedSessionTime // ignore: cast_nullable_to_non_nullable
as Duration,completedChantIds: null == completedChantIds ? _self._completedChantIds : completedChantIds // ignore: cast_nullable_to_non_nullable
as List<String>,completedChantsElapsedTime: null == completedChantsElapsedTime ? _self.completedChantsElapsedTime : completedChantsElapsedTime // ignore: cast_nullable_to_non_nullable
as Duration,lastChantCompletedAt: freezed == lastChantCompletedAt ? _self.lastChantCompletedAt : lastChantCompletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of ChantingStateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CachingProgressEntityCopyWith<$Res> get cachingProgress {
  
  return $CachingProgressEntityCopyWith<$Res>(_self.cachingProgress, (value) {
    return _then(_self.copyWith(cachingProgress: value));
  });
}/// Create a copy of ChantingStateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChantPlaybackStateEntityCopyWith<$Res> get playbackState {
  
  return $ChantPlaybackStateEntityCopyWith<$Res>(_self.playbackState, (value) {
    return _then(_self.copyWith(playbackState: value));
  });
}/// Create a copy of ChantingStateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChantTrackEntityCopyWith<$Res>? get mediaItem {
    if (_self.mediaItem == null) {
    return null;
  }

  return $ChantTrackEntityCopyWith<$Res>(_self.mediaItem!, (value) {
    return _then(_self.copyWith(mediaItem: value));
  });
}/// Create a copy of ChantingStateEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LyricsDocumentEntityCopyWith<$Res>? get lyricsDocument {
    if (_self.lyricsDocument == null) {
    return null;
  }

  return $LyricsDocumentEntityCopyWith<$Res>(_self.lyricsDocument!, (value) {
    return _then(_self.copyWith(lyricsDocument: value));
  });
}
}

// dart format on
