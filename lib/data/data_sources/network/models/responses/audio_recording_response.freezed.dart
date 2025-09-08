// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audio_recording_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioRecordingResponse {
  @JsonKey(name: 'id')
  String get id;
  @JsonKey(name: 'title')
  String get title;
  @JsonKey(name: 'file_path')
  String get filePath;
  @JsonKey(name: 'created_at')
  String get createdAt;
  @JsonKey(name: 'duration_ms')
  int get durationMs;
  @JsonKey(name: 'file_size')
  int get fileSize;
  @JsonKey(name: 'tags')
  List<String> get tags;
  @JsonKey(name: 'description')
  String? get description;
  @JsonKey(name: 'cloud_url')
  String? get cloudUrl;
  @JsonKey(name: 'is_synced')
  bool get isSynced;
  @JsonKey(name: 'is_uploading')
  bool get isUploading;
  @JsonKey(name: 'last_played_at')
  String? get lastPlayedAt;
  @JsonKey(name: 'play_count')
  int get playCount;

  /// Create a copy of AudioRecordingResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AudioRecordingResponseCopyWith<AudioRecordingResponse> get copyWith =>
      _$AudioRecordingResponseCopyWithImpl<AudioRecordingResponse>(
          this as AudioRecordingResponse, _$identity);

  /// Serializes this AudioRecordingResponse to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AudioRecordingResponse &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.filePath, filePath) ||
                other.filePath == filePath) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.durationMs, durationMs) ||
                other.durationMs == durationMs) &&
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
      durationMs,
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
    return 'AudioRecordingResponse(id: $id, title: $title, filePath: $filePath, createdAt: $createdAt, durationMs: $durationMs, fileSize: $fileSize, tags: $tags, description: $description, cloudUrl: $cloudUrl, isSynced: $isSynced, isUploading: $isUploading, lastPlayedAt: $lastPlayedAt, playCount: $playCount)';
  }
}

/// @nodoc
abstract mixin class $AudioRecordingResponseCopyWith<$Res> {
  factory $AudioRecordingResponseCopyWith(AudioRecordingResponse value,
          $Res Function(AudioRecordingResponse) _then) =
      _$AudioRecordingResponseCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String id,
      @JsonKey(name: 'title') String title,
      @JsonKey(name: 'file_path') String filePath,
      @JsonKey(name: 'created_at') String createdAt,
      @JsonKey(name: 'duration_ms') int durationMs,
      @JsonKey(name: 'file_size') int fileSize,
      @JsonKey(name: 'tags') List<String> tags,
      @JsonKey(name: 'description') String? description,
      @JsonKey(name: 'cloud_url') String? cloudUrl,
      @JsonKey(name: 'is_synced') bool isSynced,
      @JsonKey(name: 'is_uploading') bool isUploading,
      @JsonKey(name: 'last_played_at') String? lastPlayedAt,
      @JsonKey(name: 'play_count') int playCount});
}

/// @nodoc
class _$AudioRecordingResponseCopyWithImpl<$Res>
    implements $AudioRecordingResponseCopyWith<$Res> {
  _$AudioRecordingResponseCopyWithImpl(this._self, this._then);

  final AudioRecordingResponse _self;
  final $Res Function(AudioRecordingResponse) _then;

  /// Create a copy of AudioRecordingResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? filePath = null,
    Object? createdAt = null,
    Object? durationMs = null,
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
              as String,
      durationMs: null == durationMs
          ? _self.durationMs
          : durationMs // ignore: cast_nullable_to_non_nullable
              as int,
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
              as String?,
      playCount: null == playCount
          ? _self.playCount
          : playCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [AudioRecordingResponse].
extension AudioRecordingResponsePatterns on AudioRecordingResponse {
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
    TResult Function(_AudioRecordingResponse value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AudioRecordingResponse() when $default != null:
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
    TResult Function(_AudioRecordingResponse value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AudioRecordingResponse():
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
    TResult? Function(_AudioRecordingResponse value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AudioRecordingResponse() when $default != null:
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
            @JsonKey(name: 'id') String id,
            @JsonKey(name: 'title') String title,
            @JsonKey(name: 'file_path') String filePath,
            @JsonKey(name: 'created_at') String createdAt,
            @JsonKey(name: 'duration_ms') int durationMs,
            @JsonKey(name: 'file_size') int fileSize,
            @JsonKey(name: 'tags') List<String> tags,
            @JsonKey(name: 'description') String? description,
            @JsonKey(name: 'cloud_url') String? cloudUrl,
            @JsonKey(name: 'is_synced') bool isSynced,
            @JsonKey(name: 'is_uploading') bool isUploading,
            @JsonKey(name: 'last_played_at') String? lastPlayedAt,
            @JsonKey(name: 'play_count') int playCount)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AudioRecordingResponse() when $default != null:
        return $default(
            _that.id,
            _that.title,
            _that.filePath,
            _that.createdAt,
            _that.durationMs,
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
            @JsonKey(name: 'id') String id,
            @JsonKey(name: 'title') String title,
            @JsonKey(name: 'file_path') String filePath,
            @JsonKey(name: 'created_at') String createdAt,
            @JsonKey(name: 'duration_ms') int durationMs,
            @JsonKey(name: 'file_size') int fileSize,
            @JsonKey(name: 'tags') List<String> tags,
            @JsonKey(name: 'description') String? description,
            @JsonKey(name: 'cloud_url') String? cloudUrl,
            @JsonKey(name: 'is_synced') bool isSynced,
            @JsonKey(name: 'is_uploading') bool isUploading,
            @JsonKey(name: 'last_played_at') String? lastPlayedAt,
            @JsonKey(name: 'play_count') int playCount)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AudioRecordingResponse():
        return $default(
            _that.id,
            _that.title,
            _that.filePath,
            _that.createdAt,
            _that.durationMs,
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
            @JsonKey(name: 'id') String id,
            @JsonKey(name: 'title') String title,
            @JsonKey(name: 'file_path') String filePath,
            @JsonKey(name: 'created_at') String createdAt,
            @JsonKey(name: 'duration_ms') int durationMs,
            @JsonKey(name: 'file_size') int fileSize,
            @JsonKey(name: 'tags') List<String> tags,
            @JsonKey(name: 'description') String? description,
            @JsonKey(name: 'cloud_url') String? cloudUrl,
            @JsonKey(name: 'is_synced') bool isSynced,
            @JsonKey(name: 'is_uploading') bool isUploading,
            @JsonKey(name: 'last_played_at') String? lastPlayedAt,
            @JsonKey(name: 'play_count') int playCount)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AudioRecordingResponse() when $default != null:
        return $default(
            _that.id,
            _that.title,
            _that.filePath,
            _that.createdAt,
            _that.durationMs,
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
class _AudioRecordingResponse implements AudioRecordingResponse {
  const _AudioRecordingResponse(
      {@JsonKey(name: 'id') required this.id,
      @JsonKey(name: 'title') required this.title,
      @JsonKey(name: 'file_path') required this.filePath,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'duration_ms') required this.durationMs,
      @JsonKey(name: 'file_size') required this.fileSize,
      @JsonKey(name: 'tags') final List<String> tags = const [],
      @JsonKey(name: 'description') this.description,
      @JsonKey(name: 'cloud_url') this.cloudUrl,
      @JsonKey(name: 'is_synced') this.isSynced = false,
      @JsonKey(name: 'is_uploading') this.isUploading = false,
      @JsonKey(name: 'last_played_at') this.lastPlayedAt,
      @JsonKey(name: 'play_count') this.playCount = 0})
      : _tags = tags;
  factory _AudioRecordingResponse.fromJson(Map<String, dynamic> json) =>
      _$AudioRecordingResponseFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String id;
  @override
  @JsonKey(name: 'title')
  final String title;
  @override
  @JsonKey(name: 'file_path')
  final String filePath;
  @override
  @JsonKey(name: 'created_at')
  final String createdAt;
  @override
  @JsonKey(name: 'duration_ms')
  final int durationMs;
  @override
  @JsonKey(name: 'file_size')
  final int fileSize;
  final List<String> _tags;
  @override
  @JsonKey(name: 'tags')
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  @JsonKey(name: 'description')
  final String? description;
  @override
  @JsonKey(name: 'cloud_url')
  final String? cloudUrl;
  @override
  @JsonKey(name: 'is_synced')
  final bool isSynced;
  @override
  @JsonKey(name: 'is_uploading')
  final bool isUploading;
  @override
  @JsonKey(name: 'last_played_at')
  final String? lastPlayedAt;
  @override
  @JsonKey(name: 'play_count')
  final int playCount;

  /// Create a copy of AudioRecordingResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AudioRecordingResponseCopyWith<_AudioRecordingResponse> get copyWith =>
      __$AudioRecordingResponseCopyWithImpl<_AudioRecordingResponse>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AudioRecordingResponseToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AudioRecordingResponse &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.filePath, filePath) ||
                other.filePath == filePath) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.durationMs, durationMs) ||
                other.durationMs == durationMs) &&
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
      durationMs,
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
    return 'AudioRecordingResponse(id: $id, title: $title, filePath: $filePath, createdAt: $createdAt, durationMs: $durationMs, fileSize: $fileSize, tags: $tags, description: $description, cloudUrl: $cloudUrl, isSynced: $isSynced, isUploading: $isUploading, lastPlayedAt: $lastPlayedAt, playCount: $playCount)';
  }
}

/// @nodoc
abstract mixin class _$AudioRecordingResponseCopyWith<$Res>
    implements $AudioRecordingResponseCopyWith<$Res> {
  factory _$AudioRecordingResponseCopyWith(_AudioRecordingResponse value,
          $Res Function(_AudioRecordingResponse) _then) =
      __$AudioRecordingResponseCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String id,
      @JsonKey(name: 'title') String title,
      @JsonKey(name: 'file_path') String filePath,
      @JsonKey(name: 'created_at') String createdAt,
      @JsonKey(name: 'duration_ms') int durationMs,
      @JsonKey(name: 'file_size') int fileSize,
      @JsonKey(name: 'tags') List<String> tags,
      @JsonKey(name: 'description') String? description,
      @JsonKey(name: 'cloud_url') String? cloudUrl,
      @JsonKey(name: 'is_synced') bool isSynced,
      @JsonKey(name: 'is_uploading') bool isUploading,
      @JsonKey(name: 'last_played_at') String? lastPlayedAt,
      @JsonKey(name: 'play_count') int playCount});
}

/// @nodoc
class __$AudioRecordingResponseCopyWithImpl<$Res>
    implements _$AudioRecordingResponseCopyWith<$Res> {
  __$AudioRecordingResponseCopyWithImpl(this._self, this._then);

  final _AudioRecordingResponse _self;
  final $Res Function(_AudioRecordingResponse) _then;

  /// Create a copy of AudioRecordingResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? filePath = null,
    Object? createdAt = null,
    Object? durationMs = null,
    Object? fileSize = null,
    Object? tags = null,
    Object? description = freezed,
    Object? cloudUrl = freezed,
    Object? isSynced = null,
    Object? isUploading = null,
    Object? lastPlayedAt = freezed,
    Object? playCount = null,
  }) {
    return _then(_AudioRecordingResponse(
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
              as String,
      durationMs: null == durationMs
          ? _self.durationMs
          : durationMs // ignore: cast_nullable_to_non_nullable
              as int,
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
              as String?,
      playCount: null == playCount
          ? _self.playCount
          : playCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
