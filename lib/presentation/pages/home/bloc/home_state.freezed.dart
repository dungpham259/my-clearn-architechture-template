// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HomeState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is HomeState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'HomeState()';
  }
}

/// @nodoc
class $HomeStateCopyWith<$Res> {
  $HomeStateCopyWith(HomeState _, $Res Function(HomeState) __);
}

/// Adds pattern-matching-related methods to [HomeState].
extension HomeStatePatterns on HomeState {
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
    TResult Function(HomeInitial value)? initial,
    TResult Function(HomeLoading value)? loading,
    TResult Function(HomeLoaded value)? loaded,
    TResult Function(HomeError value)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case HomeInitial() when initial != null:
        return initial(_that);
      case HomeLoading() when loading != null:
        return loading(_that);
      case HomeLoaded() when loaded != null:
        return loaded(_that);
      case HomeError() when error != null:
        return error(_that);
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
    required TResult Function(HomeInitial value) initial,
    required TResult Function(HomeLoading value) loading,
    required TResult Function(HomeLoaded value) loaded,
    required TResult Function(HomeError value) error,
  }) {
    final _that = this;
    switch (_that) {
      case HomeInitial():
        return initial(_that);
      case HomeLoading():
        return loading(_that);
      case HomeLoaded():
        return loaded(_that);
      case HomeError():
        return error(_that);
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
    TResult? Function(HomeInitial value)? initial,
    TResult? Function(HomeLoading value)? loading,
    TResult? Function(HomeLoaded value)? loaded,
    TResult? Function(HomeError value)? error,
  }) {
    final _that = this;
    switch (_that) {
      case HomeInitial() when initial != null:
        return initial(_that);
      case HomeLoading() when loading != null:
        return loading(_that);
      case HomeLoaded() when loaded != null:
        return loaded(_that);
      case HomeError() when error != null:
        return error(_that);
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
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
            List<AudioRecording> recordings,
            bool isRecording,
            String? currentRecordingId,
            Duration recordingDuration,
            bool isPlaying,
            String? playingRecordingId,
            Duration playbackPosition,
            Duration playbackDuration,
            bool isSyncing,
            String? uploadingRecordingId)?
        loaded,
    TResult Function(String message, String? code)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case HomeInitial() when initial != null:
        return initial();
      case HomeLoading() when loading != null:
        return loading();
      case HomeLoaded() when loaded != null:
        return loaded(
            _that.recordings,
            _that.isRecording,
            _that.currentRecordingId,
            _that.recordingDuration,
            _that.isPlaying,
            _that.playingRecordingId,
            _that.playbackPosition,
            _that.playbackDuration,
            _that.isSyncing,
            _that.uploadingRecordingId);
      case HomeError() when error != null:
        return error(_that.message, _that.code);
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
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
            List<AudioRecording> recordings,
            bool isRecording,
            String? currentRecordingId,
            Duration recordingDuration,
            bool isPlaying,
            String? playingRecordingId,
            Duration playbackPosition,
            Duration playbackDuration,
            bool isSyncing,
            String? uploadingRecordingId)
        loaded,
    required TResult Function(String message, String? code) error,
  }) {
    final _that = this;
    switch (_that) {
      case HomeInitial():
        return initial();
      case HomeLoading():
        return loading();
      case HomeLoaded():
        return loaded(
            _that.recordings,
            _that.isRecording,
            _that.currentRecordingId,
            _that.recordingDuration,
            _that.isPlaying,
            _that.playingRecordingId,
            _that.playbackPosition,
            _that.playbackDuration,
            _that.isSyncing,
            _that.uploadingRecordingId);
      case HomeError():
        return error(_that.message, _that.code);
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
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
            List<AudioRecording> recordings,
            bool isRecording,
            String? currentRecordingId,
            Duration recordingDuration,
            bool isPlaying,
            String? playingRecordingId,
            Duration playbackPosition,
            Duration playbackDuration,
            bool isSyncing,
            String? uploadingRecordingId)?
        loaded,
    TResult? Function(String message, String? code)? error,
  }) {
    final _that = this;
    switch (_that) {
      case HomeInitial() when initial != null:
        return initial();
      case HomeLoading() when loading != null:
        return loading();
      case HomeLoaded() when loaded != null:
        return loaded(
            _that.recordings,
            _that.isRecording,
            _that.currentRecordingId,
            _that.recordingDuration,
            _that.isPlaying,
            _that.playingRecordingId,
            _that.playbackPosition,
            _that.playbackDuration,
            _that.isSyncing,
            _that.uploadingRecordingId);
      case HomeError() when error != null:
        return error(_that.message, _that.code);
      case _:
        return null;
    }
  }
}

/// @nodoc

class HomeInitial implements HomeState {
  const HomeInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is HomeInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'HomeState.initial()';
  }
}

/// @nodoc

class HomeLoading implements HomeState {
  const HomeLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is HomeLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'HomeState.loading()';
  }
}

/// @nodoc

class HomeLoaded implements HomeState {
  const HomeLoaded(
      {required final List<AudioRecording> recordings,
      this.isRecording = false,
      this.currentRecordingId,
      this.recordingDuration = Duration.zero,
      this.isPlaying = false,
      this.playingRecordingId,
      this.playbackPosition = Duration.zero,
      this.playbackDuration = Duration.zero,
      this.isSyncing = false,
      this.uploadingRecordingId})
      : _recordings = recordings;

  final List<AudioRecording> _recordings;
  List<AudioRecording> get recordings {
    if (_recordings is EqualUnmodifiableListView) return _recordings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recordings);
  }

  @JsonKey()
  final bool isRecording;
  final String? currentRecordingId;
  @JsonKey()
  final Duration recordingDuration;
// Playback state
  @JsonKey()
  final bool isPlaying;
  final String? playingRecordingId;
  @JsonKey()
  final Duration playbackPosition;
  @JsonKey()
  final Duration playbackDuration;
// Cloud sync state
  @JsonKey()
  final bool isSyncing;
  final String? uploadingRecordingId;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HomeLoadedCopyWith<HomeLoaded> get copyWith =>
      _$HomeLoadedCopyWithImpl<HomeLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HomeLoaded &&
            const DeepCollectionEquality()
                .equals(other._recordings, _recordings) &&
            (identical(other.isRecording, isRecording) ||
                other.isRecording == isRecording) &&
            (identical(other.currentRecordingId, currentRecordingId) ||
                other.currentRecordingId == currentRecordingId) &&
            (identical(other.recordingDuration, recordingDuration) ||
                other.recordingDuration == recordingDuration) &&
            (identical(other.isPlaying, isPlaying) ||
                other.isPlaying == isPlaying) &&
            (identical(other.playingRecordingId, playingRecordingId) ||
                other.playingRecordingId == playingRecordingId) &&
            (identical(other.playbackPosition, playbackPosition) ||
                other.playbackPosition == playbackPosition) &&
            (identical(other.playbackDuration, playbackDuration) ||
                other.playbackDuration == playbackDuration) &&
            (identical(other.isSyncing, isSyncing) ||
                other.isSyncing == isSyncing) &&
            (identical(other.uploadingRecordingId, uploadingRecordingId) ||
                other.uploadingRecordingId == uploadingRecordingId));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_recordings),
      isRecording,
      currentRecordingId,
      recordingDuration,
      isPlaying,
      playingRecordingId,
      playbackPosition,
      playbackDuration,
      isSyncing,
      uploadingRecordingId);

  @override
  String toString() {
    return 'HomeState.loaded(recordings: $recordings, isRecording: $isRecording, currentRecordingId: $currentRecordingId, recordingDuration: $recordingDuration, isPlaying: $isPlaying, playingRecordingId: $playingRecordingId, playbackPosition: $playbackPosition, playbackDuration: $playbackDuration, isSyncing: $isSyncing, uploadingRecordingId: $uploadingRecordingId)';
  }
}

/// @nodoc
abstract mixin class $HomeLoadedCopyWith<$Res>
    implements $HomeStateCopyWith<$Res> {
  factory $HomeLoadedCopyWith(
          HomeLoaded value, $Res Function(HomeLoaded) _then) =
      _$HomeLoadedCopyWithImpl;
  @useResult
  $Res call(
      {List<AudioRecording> recordings,
      bool isRecording,
      String? currentRecordingId,
      Duration recordingDuration,
      bool isPlaying,
      String? playingRecordingId,
      Duration playbackPosition,
      Duration playbackDuration,
      bool isSyncing,
      String? uploadingRecordingId});
}

/// @nodoc
class _$HomeLoadedCopyWithImpl<$Res> implements $HomeLoadedCopyWith<$Res> {
  _$HomeLoadedCopyWithImpl(this._self, this._then);

  final HomeLoaded _self;
  final $Res Function(HomeLoaded) _then;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? recordings = null,
    Object? isRecording = null,
    Object? currentRecordingId = freezed,
    Object? recordingDuration = null,
    Object? isPlaying = null,
    Object? playingRecordingId = freezed,
    Object? playbackPosition = null,
    Object? playbackDuration = null,
    Object? isSyncing = null,
    Object? uploadingRecordingId = freezed,
  }) {
    return _then(HomeLoaded(
      recordings: null == recordings
          ? _self._recordings
          : recordings // ignore: cast_nullable_to_non_nullable
              as List<AudioRecording>,
      isRecording: null == isRecording
          ? _self.isRecording
          : isRecording // ignore: cast_nullable_to_non_nullable
              as bool,
      currentRecordingId: freezed == currentRecordingId
          ? _self.currentRecordingId
          : currentRecordingId // ignore: cast_nullable_to_non_nullable
              as String?,
      recordingDuration: null == recordingDuration
          ? _self.recordingDuration
          : recordingDuration // ignore: cast_nullable_to_non_nullable
              as Duration,
      isPlaying: null == isPlaying
          ? _self.isPlaying
          : isPlaying // ignore: cast_nullable_to_non_nullable
              as bool,
      playingRecordingId: freezed == playingRecordingId
          ? _self.playingRecordingId
          : playingRecordingId // ignore: cast_nullable_to_non_nullable
              as String?,
      playbackPosition: null == playbackPosition
          ? _self.playbackPosition
          : playbackPosition // ignore: cast_nullable_to_non_nullable
              as Duration,
      playbackDuration: null == playbackDuration
          ? _self.playbackDuration
          : playbackDuration // ignore: cast_nullable_to_non_nullable
              as Duration,
      isSyncing: null == isSyncing
          ? _self.isSyncing
          : isSyncing // ignore: cast_nullable_to_non_nullable
              as bool,
      uploadingRecordingId: freezed == uploadingRecordingId
          ? _self.uploadingRecordingId
          : uploadingRecordingId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class HomeError implements HomeState {
  const HomeError({required this.message, this.code});

  final String message;
  final String? code;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HomeErrorCopyWith<HomeError> get copyWith =>
      _$HomeErrorCopyWithImpl<HomeError>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HomeError &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, code);

  @override
  String toString() {
    return 'HomeState.error(message: $message, code: $code)';
  }
}

/// @nodoc
abstract mixin class $HomeErrorCopyWith<$Res>
    implements $HomeStateCopyWith<$Res> {
  factory $HomeErrorCopyWith(HomeError value, $Res Function(HomeError) _then) =
      _$HomeErrorCopyWithImpl;
  @useResult
  $Res call({String message, String? code});
}

/// @nodoc
class _$HomeErrorCopyWithImpl<$Res> implements $HomeErrorCopyWith<$Res> {
  _$HomeErrorCopyWithImpl(this._self, this._then);

  final HomeError _self;
  final $Res Function(HomeError) _then;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
    Object? code = freezed,
  }) {
    return _then(HomeError(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      code: freezed == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
