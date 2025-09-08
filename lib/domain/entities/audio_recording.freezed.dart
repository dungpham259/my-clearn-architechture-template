// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audio_recording.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioRecording {
  String get id;
  String get title;
  String get filePath;
  DateTime get createdAt;
  Duration get duration;
  int get fileSize;
  List<String> get tags;
  String? get description;
  String? get cloudUrl;
  bool get isSynced;
  bool get isUploading;
  DateTime? get lastPlayedAt;
  int get playCount;

  /// Create a copy of AudioRecording
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AudioRecordingCopyWith<AudioRecording> get copyWith =>
      _$AudioRecordingCopyWithImpl<AudioRecording>(
          this as AudioRecording, _$identity);

  /// Serializes this AudioRecording to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AudioRecording &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.filePath, filePath) ||
                other.filePath == filePath) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.fileSize, fileSize) ||
                other.fileSize == fileSize) &&
            const DeepCollectionEquality().equals(other.tags, tags) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.cloudUrl, cloudUrl) ||
                other.cloudUrl == cloudUrl) &&
            (identical(other.isSynced, isSynced) ||
                other.isSynced == isSynced) &&
            (identical(other.isUploading, isUploading) ||
                other.isUploading == isUploading) &&
            (identical(other.lastPlayedAt, lastPlayedAt) ||
                other.lastPlayedAt == lastPlayedAt) &&
            (identical(other.playCount, playCount) ||
                other.playCount == playCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      filePath,
      createdAt,
      duration,
      fileSize,
      const DeepCollectionEquality().hash(tags),
      description,
      cloudUrl,
      isSynced,
      isUploading,
      lastPlayedAt,
      playCount);

  @override
  String toString() {
    return 'AudioRecording(id: $id, title: $title, filePath: $filePath, createdAt: $createdAt, duration: $duration, fileSize: $fileSize, tags: $tags, description: $description, cloudUrl: $cloudUrl, isSynced: $isSynced, isUploading: $isUploading, lastPlayedAt: $lastPlayedAt, playCount: $playCount)';
  }
}

/// @nodoc
abstract mixin class $AudioRecordingCopyWith<$Res> {
  factory $AudioRecordingCopyWith(
          AudioRecording value, $Res Function(AudioRecording) _then) =
      _$AudioRecordingCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String title,
      String filePath,
      DateTime createdAt,
      Duration duration,
      int fileSize,
      List<String> tags,
      String? description,
      String? cloudUrl,
      bool isSynced,
      bool isUploading,
      DateTime? lastPlayedAt,
      int playCount});
}

/// @nodoc
class _$AudioRecordingCopyWithImpl<$Res>
    implements $AudioRecordingCopyWith<$Res> {
  _$AudioRecordingCopyWithImpl(this._self, this._then);

  final AudioRecording _self;
  final $Res Function(AudioRecording) _then;

  /// Create a copy of AudioRecording
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? filePath = null,
    Object? createdAt = null,
    Object? duration = null,
    Object? fileSize = null,
    Object? tags = null,
    Object? description = freezed,
    Object? cloudUrl = freezed,
    Object? isSynced = null,
    Object? isUploading = null,
    Object? lastPlayedAt = freezed,
    Object? playCount = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      filePath: null == filePath
          ? _self.filePath
          : filePath // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      duration: null == duration
          ? _self.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as Duration,
      fileSize: null == fileSize
          ? _self.fileSize
          : fileSize // ignore: cast_nullable_to_non_nullable
              as int,
      tags: null == tags
          ? _self.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      cloudUrl: freezed == cloudUrl
          ? _self.cloudUrl
          : cloudUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      isSynced: null == isSynced
          ? _self.isSynced
          : isSynced // ignore: cast_nullable_to_non_nullable
              as bool,
      isUploading: null == isUploading
          ? _self.isUploading
          : isUploading // ignore: cast_nullable_to_non_nullable
              as bool,
      lastPlayedAt: freezed == lastPlayedAt
          ? _self.lastPlayedAt
          : lastPlayedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      playCount: null == playCount
          ? _self.playCount
          : playCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [AudioRecording].
extension AudioRecordingPatterns on AudioRecording {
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
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_AudioRecording value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AudioRecording() when $default != null:
        return $default(_that);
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
  TResult map<TResult extends Object?>(
    TResult Function(_AudioRecording value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AudioRecording():
        return $default(_that);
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
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_AudioRecording value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AudioRecording() when $default != null:
        return $default(_that);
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
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String title,
            String filePath,
            DateTime createdAt,
            Duration duration,
            int fileSize,
            List<String> tags,
            String? description,
            String? cloudUrl,
            bool isSynced,
            bool isUploading,
            DateTime? lastPlayedAt,
            int playCount)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AudioRecording() when $default != null:
        return $default(
            _that.id,
            _that.title,
            _that.filePath,
            _that.createdAt,
            _that.duration,
            _that.fileSize,
            _that.tags,
            _that.description,
            _that.cloudUrl,
            _that.isSynced,
            _that.isUploading,
            _that.lastPlayedAt,
            _that.playCount);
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
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String title,
            String filePath,
            DateTime createdAt,
            Duration duration,
            int fileSize,
            List<String> tags,
            String? description,
            String? cloudUrl,
            bool isSynced,
            bool isUploading,
            DateTime? lastPlayedAt,
            int playCount)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AudioRecording():
        return $default(
            _that.id,
            _that.title,
            _that.filePath,
            _that.createdAt,
            _that.duration,
            _that.fileSize,
            _that.tags,
            _that.description,
            _that.cloudUrl,
            _that.isSynced,
            _that.isUploading,
            _that.lastPlayedAt,
            _that.playCount);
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
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String title,
            String filePath,
            DateTime createdAt,
            Duration duration,
            int fileSize,
            List<String> tags,
            String? description,
            String? cloudUrl,
            bool isSynced,
            bool isUploading,
            DateTime? lastPlayedAt,
            int playCount)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AudioRecording() when $default != null:
        return $default(
            _that.id,
            _that.title,
            _that.filePath,
            _that.createdAt,
            _that.duration,
            _that.fileSize,
            _that.tags,
            _that.description,
            _that.cloudUrl,
            _that.isSynced,
            _that.isUploading,
            _that.lastPlayedAt,
            _that.playCount);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _AudioRecording implements AudioRecording {
  const _AudioRecording(
      {required this.id,
      required this.title,
      required this.filePath,
      required this.createdAt,
      required this.duration,
      required this.fileSize,
      final List<String> tags = const [],
      this.description,
      this.cloudUrl,
      this.isSynced = false,
      this.isUploading = false,
      this.lastPlayedAt,
      this.playCount = 0})
      : _tags = tags;
  factory _AudioRecording.fromJson(Map<String, dynamic> json) =>
      _$AudioRecordingFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String filePath;
  @override
  final DateTime createdAt;
  @override
  final Duration duration;
  @override
  final int fileSize;
  final List<String> _tags;
  @override
  @JsonKey()
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  final String? description;
  @override
  final String? cloudUrl;
  @override
  @JsonKey()
  final bool isSynced;
  @override
  @JsonKey()
  final bool isUploading;
  @override
  final DateTime? lastPlayedAt;
  @override
  @JsonKey()
  final int playCount;

  /// Create a copy of AudioRecording
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AudioRecordingCopyWith<_AudioRecording> get copyWith =>
      __$AudioRecordingCopyWithImpl<_AudioRecording>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AudioRecordingToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AudioRecording &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.filePath, filePath) ||
                other.filePath == filePath) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.fileSize, fileSize) ||
                other.fileSize == fileSize) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.cloudUrl, cloudUrl) ||
                other.cloudUrl == cloudUrl) &&
            (identical(other.isSynced, isSynced) ||
                other.isSynced == isSynced) &&
            (identical(other.isUploading, isUploading) ||
                other.isUploading == isUploading) &&
            (identical(other.lastPlayedAt, lastPlayedAt) ||
                other.lastPlayedAt == lastPlayedAt) &&
            (identical(other.playCount, playCount) ||
                other.playCount == playCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      filePath,
      createdAt,
      duration,
      fileSize,
      const DeepCollectionEquality().hash(_tags),
      description,
      cloudUrl,
      isSynced,
      isUploading,
      lastPlayedAt,
      playCount);

  @override
  String toString() {
    return 'AudioRecording(id: $id, title: $title, filePath: $filePath, createdAt: $createdAt, duration: $duration, fileSize: $fileSize, tags: $tags, description: $description, cloudUrl: $cloudUrl, isSynced: $isSynced, isUploading: $isUploading, lastPlayedAt: $lastPlayedAt, playCount: $playCount)';
  }
}

/// @nodoc
abstract mixin class _$AudioRecordingCopyWith<$Res>
    implements $AudioRecordingCopyWith<$Res> {
  factory _$AudioRecordingCopyWith(
          _AudioRecording value, $Res Function(_AudioRecording) _then) =
      __$AudioRecordingCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String filePath,
      DateTime createdAt,
      Duration duration,
      int fileSize,
      List<String> tags,
      String? description,
      String? cloudUrl,
      bool isSynced,
      bool isUploading,
      DateTime? lastPlayedAt,
      int playCount});
}

/// @nodoc
class __$AudioRecordingCopyWithImpl<$Res>
    implements _$AudioRecordingCopyWith<$Res> {
  __$AudioRecordingCopyWithImpl(this._self, this._then);

  final _AudioRecording _self;
  final $Res Function(_AudioRecording) _then;

  /// Create a copy of AudioRecording
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? filePath = null,
    Object? createdAt = null,
    Object? duration = null,
    Object? fileSize = null,
    Object? tags = null,
    Object? description = freezed,
    Object? cloudUrl = freezed,
    Object? isSynced = null,
    Object? isUploading = null,
    Object? lastPlayedAt = freezed,
    Object? playCount = null,
  }) {
    return _then(_AudioRecording(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      filePath: null == filePath
          ? _self.filePath
          : filePath // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      duration: null == duration
          ? _self.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as Duration,
      fileSize: null == fileSize
          ? _self.fileSize
          : fileSize // ignore: cast_nullable_to_non_nullable
              as int,
      tags: null == tags
          ? _self._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      cloudUrl: freezed == cloudUrl
          ? _self.cloudUrl
          : cloudUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      isSynced: null == isSynced
          ? _self.isSynced
          : isSynced // ignore: cast_nullable_to_non_nullable
              as bool,
      isUploading: null == isUploading
          ? _self.isUploading
          : isUploading // ignore: cast_nullable_to_non_nullable
              as bool,
      lastPlayedAt: freezed == lastPlayedAt
          ? _self.lastPlayedAt
          : lastPlayedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      playCount: null == playCount
          ? _self.playCount
          : playCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
