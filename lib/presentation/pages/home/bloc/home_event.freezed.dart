// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HomeEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is HomeEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'HomeEvent()';
  }
}

/// @nodoc
class $HomeEventCopyWith<$Res> {
  $HomeEventCopyWith(HomeEvent _, $Res Function(HomeEvent) __);
}

/// Adds pattern-matching-related methods to [HomeEvent].
extension HomeEventPatterns on HomeEvent {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadRecordings value)? loadRecordings,
    TResult Function(StartRecording value)? startRecording,
    TResult Function(StopRecording value)? stopRecording,
    TResult Function(PauseRecording value)? pauseRecording,
    TResult Function(ResumeRecording value)? resumeRecording,
    TResult Function(DeleteRecording value)? deleteRecording,
    TResult Function(SearchRecordings value)? searchRecordings,
    TResult Function(UpdateRecordingDuration value)? updateRecordingDuration,
    TResult Function(RecordingSaved value)? recordingSaved,
    TResult Function(PlayRecordingEvent value)? playRecording,
    TResult Function(PausePlaybackEvent value)? pausePlayback,
    TResult Function(StopPlaybackEvent value)? stopPlayback,
    TResult Function(SeekToEvent value)? seekTo,
    TResult Function(UploadRecordingEvent value)? uploadRecording,
    TResult Function(SyncRecordingsEvent value)? syncRecordings,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadRecordings() when loadRecordings != null:
        return loadRecordings(_that);
      case StartRecording() when startRecording != null:
        return startRecording(_that);
      case StopRecording() when stopRecording != null:
        return stopRecording(_that);
      case PauseRecording() when pauseRecording != null:
        return pauseRecording(_that);
      case ResumeRecording() when resumeRecording != null:
        return resumeRecording(_that);
      case DeleteRecording() when deleteRecording != null:
        return deleteRecording(_that);
      case SearchRecordings() when searchRecordings != null:
        return searchRecordings(_that);
      case UpdateRecordingDuration() when updateRecordingDuration != null:
        return updateRecordingDuration(_that);
      case RecordingSaved() when recordingSaved != null:
        return recordingSaved(_that);
      case PlayRecordingEvent() when playRecording != null:
        return playRecording(_that);
      case PausePlaybackEvent() when pausePlayback != null:
        return pausePlayback(_that);
      case StopPlaybackEvent() when stopPlayback != null:
        return stopPlayback(_that);
      case SeekToEvent() when seekTo != null:
        return seekTo(_that);
      case UploadRecordingEvent() when uploadRecording != null:
        return uploadRecording(_that);
      case SyncRecordingsEvent() when syncRecordings != null:
        return syncRecordings(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadRecordings value) loadRecordings,
    required TResult Function(StartRecording value) startRecording,
    required TResult Function(StopRecording value) stopRecording,
    required TResult Function(PauseRecording value) pauseRecording,
    required TResult Function(ResumeRecording value) resumeRecording,
    required TResult Function(DeleteRecording value) deleteRecording,
    required TResult Function(SearchRecordings value) searchRecordings,
    required TResult Function(UpdateRecordingDuration value)
        updateRecordingDuration,
    required TResult Function(RecordingSaved value) recordingSaved,
    required TResult Function(PlayRecordingEvent value) playRecording,
    required TResult Function(PausePlaybackEvent value) pausePlayback,
    required TResult Function(StopPlaybackEvent value) stopPlayback,
    required TResult Function(SeekToEvent value) seekTo,
    required TResult Function(UploadRecordingEvent value) uploadRecording,
    required TResult Function(SyncRecordingsEvent value) syncRecordings,
  }) {
    final _that = this;
    switch (_that) {
      case LoadRecordings():
        return loadRecordings(_that);
      case StartRecording():
        return startRecording(_that);
      case StopRecording():
        return stopRecording(_that);
      case PauseRecording():
        return pauseRecording(_that);
      case ResumeRecording():
        return resumeRecording(_that);
      case DeleteRecording():
        return deleteRecording(_that);
      case SearchRecordings():
        return searchRecordings(_that);
      case UpdateRecordingDuration():
        return updateRecordingDuration(_that);
      case RecordingSaved():
        return recordingSaved(_that);
      case PlayRecordingEvent():
        return playRecording(_that);
      case PausePlaybackEvent():
        return pausePlayback(_that);
      case StopPlaybackEvent():
        return stopPlayback(_that);
      case SeekToEvent():
        return seekTo(_that);
      case UploadRecordingEvent():
        return uploadRecording(_that);
      case SyncRecordingsEvent():
        return syncRecordings(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadRecordings value)? loadRecordings,
    TResult? Function(StartRecording value)? startRecording,
    TResult? Function(StopRecording value)? stopRecording,
    TResult? Function(PauseRecording value)? pauseRecording,
    TResult? Function(ResumeRecording value)? resumeRecording,
    TResult? Function(DeleteRecording value)? deleteRecording,
    TResult? Function(SearchRecordings value)? searchRecordings,
    TResult? Function(UpdateRecordingDuration value)? updateRecordingDuration,
    TResult? Function(RecordingSaved value)? recordingSaved,
    TResult? Function(PlayRecordingEvent value)? playRecording,
    TResult? Function(PausePlaybackEvent value)? pausePlayback,
    TResult? Function(StopPlaybackEvent value)? stopPlayback,
    TResult? Function(SeekToEvent value)? seekTo,
    TResult? Function(UploadRecordingEvent value)? uploadRecording,
    TResult? Function(SyncRecordingsEvent value)? syncRecordings,
  }) {
    final _that = this;
    switch (_that) {
      case LoadRecordings() when loadRecordings != null:
        return loadRecordings(_that);
      case StartRecording() when startRecording != null:
        return startRecording(_that);
      case StopRecording() when stopRecording != null:
        return stopRecording(_that);
      case PauseRecording() when pauseRecording != null:
        return pauseRecording(_that);
      case ResumeRecording() when resumeRecording != null:
        return resumeRecording(_that);
      case DeleteRecording() when deleteRecording != null:
        return deleteRecording(_that);
      case SearchRecordings() when searchRecordings != null:
        return searchRecordings(_that);
      case UpdateRecordingDuration() when updateRecordingDuration != null:
        return updateRecordingDuration(_that);
      case RecordingSaved() when recordingSaved != null:
        return recordingSaved(_that);
      case PlayRecordingEvent() when playRecording != null:
        return playRecording(_that);
      case PausePlaybackEvent() when pausePlayback != null:
        return pausePlayback(_that);
      case StopPlaybackEvent() when stopPlayback != null:
        return stopPlayback(_that);
      case SeekToEvent() when seekTo != null:
        return seekTo(_that);
      case UploadRecordingEvent() when uploadRecording != null:
        return uploadRecording(_that);
      case SyncRecordingsEvent() when syncRecordings != null:
        return syncRecordings(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadRecordings,
    TResult Function()? startRecording,
    TResult Function()? stopRecording,
    TResult Function()? pauseRecording,
    TResult Function()? resumeRecording,
    TResult Function(String recordingId)? deleteRecording,
    TResult Function(String query)? searchRecordings,
    TResult Function(Duration duration)? updateRecordingDuration,
    TResult Function(AudioRecording recording)? recordingSaved,
    TResult Function(String recordingId)? playRecording,
    TResult Function()? pausePlayback,
    TResult Function()? stopPlayback,
    TResult Function(Duration position)? seekTo,
    TResult Function(AudioRecording recording)? uploadRecording,
    TResult Function()? syncRecordings,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadRecordings() when loadRecordings != null:
        return loadRecordings();
      case StartRecording() when startRecording != null:
        return startRecording();
      case StopRecording() when stopRecording != null:
        return stopRecording();
      case PauseRecording() when pauseRecording != null:
        return pauseRecording();
      case ResumeRecording() when resumeRecording != null:
        return resumeRecording();
      case DeleteRecording() when deleteRecording != null:
        return deleteRecording(_that.recordingId);
      case SearchRecordings() when searchRecordings != null:
        return searchRecordings(_that.query);
      case UpdateRecordingDuration() when updateRecordingDuration != null:
        return updateRecordingDuration(_that.duration);
      case RecordingSaved() when recordingSaved != null:
        return recordingSaved(_that.recording);
      case PlayRecordingEvent() when playRecording != null:
        return playRecording(_that.recordingId);
      case PausePlaybackEvent() when pausePlayback != null:
        return pausePlayback();
      case StopPlaybackEvent() when stopPlayback != null:
        return stopPlayback();
      case SeekToEvent() when seekTo != null:
        return seekTo(_that.position);
      case UploadRecordingEvent() when uploadRecording != null:
        return uploadRecording(_that.recording);
      case SyncRecordingsEvent() when syncRecordings != null:
        return syncRecordings();
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadRecordings,
    required TResult Function() startRecording,
    required TResult Function() stopRecording,
    required TResult Function() pauseRecording,
    required TResult Function() resumeRecording,
    required TResult Function(String recordingId) deleteRecording,
    required TResult Function(String query) searchRecordings,
    required TResult Function(Duration duration) updateRecordingDuration,
    required TResult Function(AudioRecording recording) recordingSaved,
    required TResult Function(String recordingId) playRecording,
    required TResult Function() pausePlayback,
    required TResult Function() stopPlayback,
    required TResult Function(Duration position) seekTo,
    required TResult Function(AudioRecording recording) uploadRecording,
    required TResult Function() syncRecordings,
  }) {
    final _that = this;
    switch (_that) {
      case LoadRecordings():
        return loadRecordings();
      case StartRecording():
        return startRecording();
      case StopRecording():
        return stopRecording();
      case PauseRecording():
        return pauseRecording();
      case ResumeRecording():
        return resumeRecording();
      case DeleteRecording():
        return deleteRecording(_that.recordingId);
      case SearchRecordings():
        return searchRecordings(_that.query);
      case UpdateRecordingDuration():
        return updateRecordingDuration(_that.duration);
      case RecordingSaved():
        return recordingSaved(_that.recording);
      case PlayRecordingEvent():
        return playRecording(_that.recordingId);
      case PausePlaybackEvent():
        return pausePlayback();
      case StopPlaybackEvent():
        return stopPlayback();
      case SeekToEvent():
        return seekTo(_that.position);
      case UploadRecordingEvent():
        return uploadRecording(_that.recording);
      case SyncRecordingsEvent():
        return syncRecordings();
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadRecordings,
    TResult? Function()? startRecording,
    TResult? Function()? stopRecording,
    TResult? Function()? pauseRecording,
    TResult? Function()? resumeRecording,
    TResult? Function(String recordingId)? deleteRecording,
    TResult? Function(String query)? searchRecordings,
    TResult? Function(Duration duration)? updateRecordingDuration,
    TResult? Function(AudioRecording recording)? recordingSaved,
    TResult? Function(String recordingId)? playRecording,
    TResult? Function()? pausePlayback,
    TResult? Function()? stopPlayback,
    TResult? Function(Duration position)? seekTo,
    TResult? Function(AudioRecording recording)? uploadRecording,
    TResult? Function()? syncRecordings,
  }) {
    final _that = this;
    switch (_that) {
      case LoadRecordings() when loadRecordings != null:
        return loadRecordings();
      case StartRecording() when startRecording != null:
        return startRecording();
      case StopRecording() when stopRecording != null:
        return stopRecording();
      case PauseRecording() when pauseRecording != null:
        return pauseRecording();
      case ResumeRecording() when resumeRecording != null:
        return resumeRecording();
      case DeleteRecording() when deleteRecording != null:
        return deleteRecording(_that.recordingId);
      case SearchRecordings() when searchRecordings != null:
        return searchRecordings(_that.query);
      case UpdateRecordingDuration() when updateRecordingDuration != null:
        return updateRecordingDuration(_that.duration);
      case RecordingSaved() when recordingSaved != null:
        return recordingSaved(_that.recording);
      case PlayRecordingEvent() when playRecording != null:
        return playRecording(_that.recordingId);
      case PausePlaybackEvent() when pausePlayback != null:
        return pausePlayback();
      case StopPlaybackEvent() when stopPlayback != null:
        return stopPlayback();
      case SeekToEvent() when seekTo != null:
        return seekTo(_that.position);
      case UploadRecordingEvent() when uploadRecording != null:
        return uploadRecording(_that.recording);
      case SyncRecordingsEvent() when syncRecordings != null:
        return syncRecordings();
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadRecordings implements HomeEvent {
  const LoadRecordings();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadRecordings);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'HomeEvent.loadRecordings()';
  }
}

/// @nodoc

class StartRecording implements HomeEvent {
  const StartRecording();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is StartRecording);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'HomeEvent.startRecording()';
  }
}

/// @nodoc

class StopRecording implements HomeEvent {
  const StopRecording();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is StopRecording);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'HomeEvent.stopRecording()';
  }
}

/// @nodoc

class PauseRecording implements HomeEvent {
  const PauseRecording();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PauseRecording);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'HomeEvent.pauseRecording()';
  }
}

/// @nodoc

class ResumeRecording implements HomeEvent {
  const ResumeRecording();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ResumeRecording);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'HomeEvent.resumeRecording()';
  }
}

/// @nodoc

class DeleteRecording implements HomeEvent {
  const DeleteRecording(this.recordingId);

  final String recordingId;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteRecordingCopyWith<DeleteRecording> get copyWith =>
      _$DeleteRecordingCopyWithImpl<DeleteRecording>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteRecording &&
            (identical(other.recordingId, recordingId) ||
                other.recordingId == recordingId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, recordingId);

  @override
  String toString() {
    return 'HomeEvent.deleteRecording(recordingId: $recordingId)';
  }
}

/// @nodoc
abstract mixin class $DeleteRecordingCopyWith<$Res>
    implements $HomeEventCopyWith<$Res> {
  factory $DeleteRecordingCopyWith(
          DeleteRecording value, $Res Function(DeleteRecording) _then) =
      _$DeleteRecordingCopyWithImpl;
  @useResult
  $Res call({String recordingId});
}

/// @nodoc
class _$DeleteRecordingCopyWithImpl<$Res>
    implements $DeleteRecordingCopyWith<$Res> {
  _$DeleteRecordingCopyWithImpl(this._self, this._then);

  final DeleteRecording _self;
  final $Res Function(DeleteRecording) _then;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? recordingId = null,
  }) {
    return _then(DeleteRecording(
      null == recordingId
          ? _self.recordingId
          : recordingId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class SearchRecordings implements HomeEvent {
  const SearchRecordings(this.query);

  final String query;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SearchRecordingsCopyWith<SearchRecordings> get copyWith =>
      _$SearchRecordingsCopyWithImpl<SearchRecordings>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchRecordings &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(runtimeType, query);

  @override
  String toString() {
    return 'HomeEvent.searchRecordings(query: $query)';
  }
}

/// @nodoc
abstract mixin class $SearchRecordingsCopyWith<$Res>
    implements $HomeEventCopyWith<$Res> {
  factory $SearchRecordingsCopyWith(
          SearchRecordings value, $Res Function(SearchRecordings) _then) =
      _$SearchRecordingsCopyWithImpl;
  @useResult
  $Res call({String query});
}

/// @nodoc
class _$SearchRecordingsCopyWithImpl<$Res>
    implements $SearchRecordingsCopyWith<$Res> {
  _$SearchRecordingsCopyWithImpl(this._self, this._then);

  final SearchRecordings _self;
  final $Res Function(SearchRecordings) _then;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? query = null,
  }) {
    return _then(SearchRecordings(
      null == query
          ? _self.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class UpdateRecordingDuration implements HomeEvent {
  const UpdateRecordingDuration(this.duration);

  final Duration duration;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateRecordingDurationCopyWith<UpdateRecordingDuration> get copyWith =>
      _$UpdateRecordingDurationCopyWithImpl<UpdateRecordingDuration>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateRecordingDuration &&
            (identical(other.duration, duration) ||
                other.duration == duration));
  }

  @override
  int get hashCode => Object.hash(runtimeType, duration);

  @override
  String toString() {
    return 'HomeEvent.updateRecordingDuration(duration: $duration)';
  }
}

/// @nodoc
abstract mixin class $UpdateRecordingDurationCopyWith<$Res>
    implements $HomeEventCopyWith<$Res> {
  factory $UpdateRecordingDurationCopyWith(UpdateRecordingDuration value,
          $Res Function(UpdateRecordingDuration) _then) =
      _$UpdateRecordingDurationCopyWithImpl;
  @useResult
  $Res call({Duration duration});
}

/// @nodoc
class _$UpdateRecordingDurationCopyWithImpl<$Res>
    implements $UpdateRecordingDurationCopyWith<$Res> {
  _$UpdateRecordingDurationCopyWithImpl(this._self, this._then);

  final UpdateRecordingDuration _self;
  final $Res Function(UpdateRecordingDuration) _then;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? duration = null,
  }) {
    return _then(UpdateRecordingDuration(
      null == duration
          ? _self.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as Duration,
    ));
  }
}

/// @nodoc

class RecordingSaved implements HomeEvent {
  const RecordingSaved(this.recording);

  final AudioRecording recording;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RecordingSavedCopyWith<RecordingSaved> get copyWith =>
      _$RecordingSavedCopyWithImpl<RecordingSaved>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RecordingSaved &&
            (identical(other.recording, recording) ||
                other.recording == recording));
  }

  @override
  int get hashCode => Object.hash(runtimeType, recording);

  @override
  String toString() {
    return 'HomeEvent.recordingSaved(recording: $recording)';
  }
}

/// @nodoc
abstract mixin class $RecordingSavedCopyWith<$Res>
    implements $HomeEventCopyWith<$Res> {
  factory $RecordingSavedCopyWith(
          RecordingSaved value, $Res Function(RecordingSaved) _then) =
      _$RecordingSavedCopyWithImpl;
  @useResult
  $Res call({AudioRecording recording});

  $AudioRecordingCopyWith<$Res> get recording;
}

/// @nodoc
class _$RecordingSavedCopyWithImpl<$Res>
    implements $RecordingSavedCopyWith<$Res> {
  _$RecordingSavedCopyWithImpl(this._self, this._then);

  final RecordingSaved _self;
  final $Res Function(RecordingSaved) _then;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? recording = null,
  }) {
    return _then(RecordingSaved(
      null == recording
          ? _self.recording
          : recording // ignore: cast_nullable_to_non_nullable
              as AudioRecording,
    ));
  }

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AudioRecordingCopyWith<$Res> get recording {
    return $AudioRecordingCopyWith<$Res>(_self.recording, (value) {
      return _then(_self.copyWith(recording: value));
    });
  }
}

/// @nodoc

class PlayRecordingEvent implements HomeEvent {
  const PlayRecordingEvent(this.recordingId);

  final String recordingId;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PlayRecordingEventCopyWith<PlayRecordingEvent> get copyWith =>
      _$PlayRecordingEventCopyWithImpl<PlayRecordingEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PlayRecordingEvent &&
            (identical(other.recordingId, recordingId) ||
                other.recordingId == recordingId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, recordingId);

  @override
  String toString() {
    return 'HomeEvent.playRecording(recordingId: $recordingId)';
  }
}

/// @nodoc
abstract mixin class $PlayRecordingEventCopyWith<$Res>
    implements $HomeEventCopyWith<$Res> {
  factory $PlayRecordingEventCopyWith(
          PlayRecordingEvent value, $Res Function(PlayRecordingEvent) _then) =
      _$PlayRecordingEventCopyWithImpl;
  @useResult
  $Res call({String recordingId});
}

/// @nodoc
class _$PlayRecordingEventCopyWithImpl<$Res>
    implements $PlayRecordingEventCopyWith<$Res> {
  _$PlayRecordingEventCopyWithImpl(this._self, this._then);

  final PlayRecordingEvent _self;
  final $Res Function(PlayRecordingEvent) _then;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? recordingId = null,
  }) {
    return _then(PlayRecordingEvent(
      null == recordingId
          ? _self.recordingId
          : recordingId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class PausePlaybackEvent implements HomeEvent {
  const PausePlaybackEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PausePlaybackEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'HomeEvent.pausePlayback()';
  }
}

/// @nodoc

class StopPlaybackEvent implements HomeEvent {
  const StopPlaybackEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is StopPlaybackEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'HomeEvent.stopPlayback()';
  }
}

/// @nodoc

class SeekToEvent implements HomeEvent {
  const SeekToEvent(this.position);

  final Duration position;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SeekToEventCopyWith<SeekToEvent> get copyWith =>
      _$SeekToEventCopyWithImpl<SeekToEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SeekToEvent &&
            (identical(other.position, position) ||
                other.position == position));
  }

  @override
  int get hashCode => Object.hash(runtimeType, position);

  @override
  String toString() {
    return 'HomeEvent.seekTo(position: $position)';
  }
}

/// @nodoc
abstract mixin class $SeekToEventCopyWith<$Res>
    implements $HomeEventCopyWith<$Res> {
  factory $SeekToEventCopyWith(
          SeekToEvent value, $Res Function(SeekToEvent) _then) =
      _$SeekToEventCopyWithImpl;
  @useResult
  $Res call({Duration position});
}

/// @nodoc
class _$SeekToEventCopyWithImpl<$Res> implements $SeekToEventCopyWith<$Res> {
  _$SeekToEventCopyWithImpl(this._self, this._then);

  final SeekToEvent _self;
  final $Res Function(SeekToEvent) _then;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? position = null,
  }) {
    return _then(SeekToEvent(
      null == position
          ? _self.position
          : position // ignore: cast_nullable_to_non_nullable
              as Duration,
    ));
  }
}

/// @nodoc

class UploadRecordingEvent implements HomeEvent {
  const UploadRecordingEvent(this.recording);

  final AudioRecording recording;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UploadRecordingEventCopyWith<UploadRecordingEvent> get copyWith =>
      _$UploadRecordingEventCopyWithImpl<UploadRecordingEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UploadRecordingEvent &&
            (identical(other.recording, recording) ||
                other.recording == recording));
  }

  @override
  int get hashCode => Object.hash(runtimeType, recording);

  @override
  String toString() {
    return 'HomeEvent.uploadRecording(recording: $recording)';
  }
}

/// @nodoc
abstract mixin class $UploadRecordingEventCopyWith<$Res>
    implements $HomeEventCopyWith<$Res> {
  factory $UploadRecordingEventCopyWith(UploadRecordingEvent value,
          $Res Function(UploadRecordingEvent) _then) =
      _$UploadRecordingEventCopyWithImpl;
  @useResult
  $Res call({AudioRecording recording});

  $AudioRecordingCopyWith<$Res> get recording;
}

/// @nodoc
class _$UploadRecordingEventCopyWithImpl<$Res>
    implements $UploadRecordingEventCopyWith<$Res> {
  _$UploadRecordingEventCopyWithImpl(this._self, this._then);

  final UploadRecordingEvent _self;
  final $Res Function(UploadRecordingEvent) _then;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? recording = null,
  }) {
    return _then(UploadRecordingEvent(
      null == recording
          ? _self.recording
          : recording // ignore: cast_nullable_to_non_nullable
              as AudioRecording,
    ));
  }

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AudioRecordingCopyWith<$Res> get recording {
    return $AudioRecordingCopyWith<$Res>(_self.recording, (value) {
      return _then(_self.copyWith(recording: value));
    });
  }
}

/// @nodoc

class SyncRecordingsEvent implements HomeEvent {
  const SyncRecordingsEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SyncRecordingsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'HomeEvent.syncRecordings()';
  }
}

// dart format on
