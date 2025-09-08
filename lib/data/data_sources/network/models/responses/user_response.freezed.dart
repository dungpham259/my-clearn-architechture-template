// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserResponse {
  @JsonKey(name: 'id')
  String get id;
  @JsonKey(name: 'email')
  String get email;
  @JsonKey(name: 'display_name')
  String? get displayName;
  @JsonKey(name: 'photo_url')
  String? get photoUrl;
  @JsonKey(name: 'created_at')
  String get createdAt;
  @JsonKey(name: 'last_login_at')
  String? get lastLoginAt;
  @JsonKey(name: 'is_premium')
  bool get isPremium;
  @JsonKey(name: 'total_recordings')
  int get totalRecordings;
  @JsonKey(name: 'total_storage_used')
  int get totalStorageUsed;

  /// Create a copy of UserResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserResponseCopyWith<UserResponse> get copyWith =>
      _$UserResponseCopyWithImpl<UserResponse>(
          this as UserResponse, _$identity);

  /// Serializes this UserResponse to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserResponse &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.photoUrl, photoUrl) ||
                other.photoUrl == photoUrl) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.lastLoginAt, lastLoginAt) ||
                other.lastLoginAt == lastLoginAt) &&
            (identical(other.isPremium, isPremium) ||
                other.isPremium == isPremium) &&
            (identical(other.totalRecordings, totalRecordings) ||
                other.totalRecordings == totalRecordings) &&
            (identical(other.totalStorageUsed, totalStorageUsed) ||
                other.totalStorageUsed == totalStorageUsed));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, email, displayName, photoUrl,
      createdAt, lastLoginAt, isPremium, totalRecordings, totalStorageUsed);

  @override
  String toString() {
    return 'UserResponse(id: $id, email: $email, displayName: $displayName, photoUrl: $photoUrl, createdAt: $createdAt, lastLoginAt: $lastLoginAt, isPremium: $isPremium, totalRecordings: $totalRecordings, totalStorageUsed: $totalStorageUsed)';
  }
}

/// @nodoc
abstract mixin class $UserResponseCopyWith<$Res> {
  factory $UserResponseCopyWith(
          UserResponse value, $Res Function(UserResponse) _then) =
      _$UserResponseCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String id,
      @JsonKey(name: 'email') String email,
      @JsonKey(name: 'display_name') String? displayName,
      @JsonKey(name: 'photo_url') String? photoUrl,
      @JsonKey(name: 'created_at') String createdAt,
      @JsonKey(name: 'last_login_at') String? lastLoginAt,
      @JsonKey(name: 'is_premium') bool isPremium,
      @JsonKey(name: 'total_recordings') int totalRecordings,
      @JsonKey(name: 'total_storage_used') int totalStorageUsed});
}

/// @nodoc
class _$UserResponseCopyWithImpl<$Res> implements $UserResponseCopyWith<$Res> {
  _$UserResponseCopyWithImpl(this._self, this._then);

  final UserResponse _self;
  final $Res Function(UserResponse) _then;

  /// Create a copy of UserResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? displayName = freezed,
    Object? photoUrl = freezed,
    Object? createdAt = null,
    Object? lastLoginAt = freezed,
    Object? isPremium = null,
    Object? totalRecordings = null,
    Object? totalStorageUsed = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: freezed == displayName
          ? _self.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      photoUrl: freezed == photoUrl
          ? _self.photoUrl
          : photoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      lastLoginAt: freezed == lastLoginAt
          ? _self.lastLoginAt
          : lastLoginAt // ignore: cast_nullable_to_non_nullable
              as String?,
      isPremium: null == isPremium
          ? _self.isPremium
          : isPremium // ignore: cast_nullable_to_non_nullable
              as bool,
      totalRecordings: null == totalRecordings
          ? _self.totalRecordings
          : totalRecordings // ignore: cast_nullable_to_non_nullable
              as int,
      totalStorageUsed: null == totalStorageUsed
          ? _self.totalStorageUsed
          : totalStorageUsed // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [UserResponse].
extension UserResponsePatterns on UserResponse {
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
    TResult Function(_UserResponse value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserResponse() when $default != null:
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
    TResult Function(_UserResponse value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserResponse():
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
    TResult? Function(_UserResponse value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserResponse() when $default != null:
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
            @JsonKey(name: 'email') String email,
            @JsonKey(name: 'display_name') String? displayName,
            @JsonKey(name: 'photo_url') String? photoUrl,
            @JsonKey(name: 'created_at') String createdAt,
            @JsonKey(name: 'last_login_at') String? lastLoginAt,
            @JsonKey(name: 'is_premium') bool isPremium,
            @JsonKey(name: 'total_recordings') int totalRecordings,
            @JsonKey(name: 'total_storage_used') int totalStorageUsed)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserResponse() when $default != null:
        return $default(
            _that.id,
            _that.email,
            _that.displayName,
            _that.photoUrl,
            _that.createdAt,
            _that.lastLoginAt,
            _that.isPremium,
            _that.totalRecordings,
            _that.totalStorageUsed);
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
            @JsonKey(name: 'email') String email,
            @JsonKey(name: 'display_name') String? displayName,
            @JsonKey(name: 'photo_url') String? photoUrl,
            @JsonKey(name: 'created_at') String createdAt,
            @JsonKey(name: 'last_login_at') String? lastLoginAt,
            @JsonKey(name: 'is_premium') bool isPremium,
            @JsonKey(name: 'total_recordings') int totalRecordings,
            @JsonKey(name: 'total_storage_used') int totalStorageUsed)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserResponse():
        return $default(
            _that.id,
            _that.email,
            _that.displayName,
            _that.photoUrl,
            _that.createdAt,
            _that.lastLoginAt,
            _that.isPremium,
            _that.totalRecordings,
            _that.totalStorageUsed);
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
            @JsonKey(name: 'email') String email,
            @JsonKey(name: 'display_name') String? displayName,
            @JsonKey(name: 'photo_url') String? photoUrl,
            @JsonKey(name: 'created_at') String createdAt,
            @JsonKey(name: 'last_login_at') String? lastLoginAt,
            @JsonKey(name: 'is_premium') bool isPremium,
            @JsonKey(name: 'total_recordings') int totalRecordings,
            @JsonKey(name: 'total_storage_used') int totalStorageUsed)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserResponse() when $default != null:
        return $default(
            _that.id,
            _that.email,
            _that.displayName,
            _that.photoUrl,
            _that.createdAt,
            _that.lastLoginAt,
            _that.isPremium,
            _that.totalRecordings,
            _that.totalStorageUsed);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _UserResponse implements UserResponse {
  const _UserResponse(
      {@JsonKey(name: 'id') required this.id,
      @JsonKey(name: 'email') required this.email,
      @JsonKey(name: 'display_name') this.displayName,
      @JsonKey(name: 'photo_url') this.photoUrl,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'last_login_at') this.lastLoginAt,
      @JsonKey(name: 'is_premium') this.isPremium = false,
      @JsonKey(name: 'total_recordings') this.totalRecordings = 0,
      @JsonKey(name: 'total_storage_used') this.totalStorageUsed = 0});
  factory _UserResponse.fromJson(Map<String, dynamic> json) =>
      _$UserResponseFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String id;
  @override
  @JsonKey(name: 'email')
  final String email;
  @override
  @JsonKey(name: 'display_name')
  final String? displayName;
  @override
  @JsonKey(name: 'photo_url')
  final String? photoUrl;
  @override
  @JsonKey(name: 'created_at')
  final String createdAt;
  @override
  @JsonKey(name: 'last_login_at')
  final String? lastLoginAt;
  @override
  @JsonKey(name: 'is_premium')
  final bool isPremium;
  @override
  @JsonKey(name: 'total_recordings')
  final int totalRecordings;
  @override
  @JsonKey(name: 'total_storage_used')
  final int totalStorageUsed;

  /// Create a copy of UserResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserResponseCopyWith<_UserResponse> get copyWith =>
      __$UserResponseCopyWithImpl<_UserResponse>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserResponseToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UserResponse &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.photoUrl, photoUrl) ||
                other.photoUrl == photoUrl) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.lastLoginAt, lastLoginAt) ||
                other.lastLoginAt == lastLoginAt) &&
            (identical(other.isPremium, isPremium) ||
                other.isPremium == isPremium) &&
            (identical(other.totalRecordings, totalRecordings) ||
                other.totalRecordings == totalRecordings) &&
            (identical(other.totalStorageUsed, totalStorageUsed) ||
                other.totalStorageUsed == totalStorageUsed));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, email, displayName, photoUrl,
      createdAt, lastLoginAt, isPremium, totalRecordings, totalStorageUsed);

  @override
  String toString() {
    return 'UserResponse(id: $id, email: $email, displayName: $displayName, photoUrl: $photoUrl, createdAt: $createdAt, lastLoginAt: $lastLoginAt, isPremium: $isPremium, totalRecordings: $totalRecordings, totalStorageUsed: $totalStorageUsed)';
  }
}

/// @nodoc
abstract mixin class _$UserResponseCopyWith<$Res>
    implements $UserResponseCopyWith<$Res> {
  factory _$UserResponseCopyWith(
          _UserResponse value, $Res Function(_UserResponse) _then) =
      __$UserResponseCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String id,
      @JsonKey(name: 'email') String email,
      @JsonKey(name: 'display_name') String? displayName,
      @JsonKey(name: 'photo_url') String? photoUrl,
      @JsonKey(name: 'created_at') String createdAt,
      @JsonKey(name: 'last_login_at') String? lastLoginAt,
      @JsonKey(name: 'is_premium') bool isPremium,
      @JsonKey(name: 'total_recordings') int totalRecordings,
      @JsonKey(name: 'total_storage_used') int totalStorageUsed});
}

/// @nodoc
class __$UserResponseCopyWithImpl<$Res>
    implements _$UserResponseCopyWith<$Res> {
  __$UserResponseCopyWithImpl(this._self, this._then);

  final _UserResponse _self;
  final $Res Function(_UserResponse) _then;

  /// Create a copy of UserResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? displayName = freezed,
    Object? photoUrl = freezed,
    Object? createdAt = null,
    Object? lastLoginAt = freezed,
    Object? isPremium = null,
    Object? totalRecordings = null,
    Object? totalStorageUsed = null,
  }) {
    return _then(_UserResponse(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: freezed == displayName
          ? _self.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      photoUrl: freezed == photoUrl
          ? _self.photoUrl
          : photoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      lastLoginAt: freezed == lastLoginAt
          ? _self.lastLoginAt
          : lastLoginAt // ignore: cast_nullable_to_non_nullable
              as String?,
      isPremium: null == isPremium
          ? _self.isPremium
          : isPremium // ignore: cast_nullable_to_non_nullable
              as bool,
      totalRecordings: null == totalRecordings
          ? _self.totalRecordings
          : totalRecordings // ignore: cast_nullable_to_non_nullable
              as int,
      totalStorageUsed: null == totalStorageUsed
          ? _self.totalStorageUsed
          : totalStorageUsed // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
