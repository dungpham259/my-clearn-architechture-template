// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'system_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SystemState {
  ThemeMode get themeMode;
  Locale get locale;
  AppException? get error;
  SystemStateAction? get action;
  bool get isAppActive;
  String get appVersion;

  /// Create a copy of SystemState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SystemStateCopyWith<SystemState> get copyWith =>
      _$SystemStateCopyWithImpl<SystemState>(this as SystemState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SystemState &&
            (identical(other.themeMode, themeMode) ||
                other.themeMode == themeMode) &&
            (identical(other.locale, locale) || other.locale == locale) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.isAppActive, isAppActive) ||
                other.isAppActive == isAppActive) &&
            (identical(other.appVersion, appVersion) ||
                other.appVersion == appVersion));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, themeMode, locale, error, action, isAppActive, appVersion);

  @override
  String toString() {
    return 'SystemState(themeMode: $themeMode, locale: $locale, error: $error, action: $action, isAppActive: $isAppActive, appVersion: $appVersion)';
  }
}

/// @nodoc
abstract mixin class $SystemStateCopyWith<$Res> {
  factory $SystemStateCopyWith(
          SystemState value, $Res Function(SystemState) _then) =
      _$SystemStateCopyWithImpl;
  @useResult
  $Res call(
      {ThemeMode themeMode,
      Locale locale,
      AppException? error,
      SystemStateAction? action,
      bool isAppActive,
      String appVersion});

  $SystemStateActionCopyWith<$Res>? get action;
}

/// @nodoc
class _$SystemStateCopyWithImpl<$Res> implements $SystemStateCopyWith<$Res> {
  _$SystemStateCopyWithImpl(this._self, this._then);

  final SystemState _self;
  final $Res Function(SystemState) _then;

  /// Create a copy of SystemState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? themeMode = null,
    Object? locale = null,
    Object? error = freezed,
    Object? action = freezed,
    Object? isAppActive = null,
    Object? appVersion = null,
  }) {
    return _then(_self.copyWith(
      themeMode: null == themeMode
          ? _self.themeMode
          : themeMode // ignore: cast_nullable_to_non_nullable
              as ThemeMode,
      locale: null == locale
          ? _self.locale
          : locale // ignore: cast_nullable_to_non_nullable
              as Locale,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as AppException?,
      action: freezed == action
          ? _self.action
          : action // ignore: cast_nullable_to_non_nullable
              as SystemStateAction?,
      isAppActive: null == isAppActive
          ? _self.isAppActive
          : isAppActive // ignore: cast_nullable_to_non_nullable
              as bool,
      appVersion: null == appVersion
          ? _self.appVersion
          : appVersion // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }

  /// Create a copy of SystemState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SystemStateActionCopyWith<$Res>? get action {
    if (_self.action == null) {
      return null;
    }

    return $SystemStateActionCopyWith<$Res>(_self.action!, (value) {
      return _then(_self.copyWith(action: value));
    });
  }
}

/// Adds pattern-matching-related methods to [SystemState].
extension SystemStatePatterns on SystemState {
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
    TResult Function(_SystemState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SystemState() when $default != null:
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
    TResult Function(_SystemState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SystemState():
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
    TResult? Function(_SystemState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SystemState() when $default != null:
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
    TResult Function(ThemeMode themeMode, Locale locale, AppException? error,
            SystemStateAction? action, bool isAppActive, String appVersion)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SystemState() when $default != null:
        return $default(_that.themeMode, _that.locale, _that.error,
            _that.action, _that.isAppActive, _that.appVersion);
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
    TResult Function(ThemeMode themeMode, Locale locale, AppException? error,
            SystemStateAction? action, bool isAppActive, String appVersion)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SystemState():
        return $default(_that.themeMode, _that.locale, _that.error,
            _that.action, _that.isAppActive, _that.appVersion);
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
    TResult? Function(ThemeMode themeMode, Locale locale, AppException? error,
            SystemStateAction? action, bool isAppActive, String appVersion)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SystemState() when $default != null:
        return $default(_that.themeMode, _that.locale, _that.error,
            _that.action, _that.isAppActive, _that.appVersion);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _SystemState implements SystemState {
  const _SystemState(
      {this.themeMode = ThemeMode.system,
      this.locale = const Locale('en', 'US'),
      this.error,
      this.action,
      this.isAppActive = false,
      this.appVersion = '1.0.0'});

  @override
  @JsonKey()
  final ThemeMode themeMode;
  @override
  @JsonKey()
  final Locale locale;
  @override
  final AppException? error;
  @override
  final SystemStateAction? action;
  @override
  @JsonKey()
  final bool isAppActive;
  @override
  @JsonKey()
  final String appVersion;

  /// Create a copy of SystemState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SystemStateCopyWith<_SystemState> get copyWith =>
      __$SystemStateCopyWithImpl<_SystemState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SystemState &&
            (identical(other.themeMode, themeMode) ||
                other.themeMode == themeMode) &&
            (identical(other.locale, locale) || other.locale == locale) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.isAppActive, isAppActive) ||
                other.isAppActive == isAppActive) &&
            (identical(other.appVersion, appVersion) ||
                other.appVersion == appVersion));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, themeMode, locale, error, action, isAppActive, appVersion);

  @override
  String toString() {
    return 'SystemState(themeMode: $themeMode, locale: $locale, error: $error, action: $action, isAppActive: $isAppActive, appVersion: $appVersion)';
  }
}

/// @nodoc
abstract mixin class _$SystemStateCopyWith<$Res>
    implements $SystemStateCopyWith<$Res> {
  factory _$SystemStateCopyWith(
          _SystemState value, $Res Function(_SystemState) _then) =
      __$SystemStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {ThemeMode themeMode,
      Locale locale,
      AppException? error,
      SystemStateAction? action,
      bool isAppActive,
      String appVersion});

  @override
  $SystemStateActionCopyWith<$Res>? get action;
}

/// @nodoc
class __$SystemStateCopyWithImpl<$Res> implements _$SystemStateCopyWith<$Res> {
  __$SystemStateCopyWithImpl(this._self, this._then);

  final _SystemState _self;
  final $Res Function(_SystemState) _then;

  /// Create a copy of SystemState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? themeMode = null,
    Object? locale = null,
    Object? error = freezed,
    Object? action = freezed,
    Object? isAppActive = null,
    Object? appVersion = null,
  }) {
    return _then(_SystemState(
      themeMode: null == themeMode
          ? _self.themeMode
          : themeMode // ignore: cast_nullable_to_non_nullable
              as ThemeMode,
      locale: null == locale
          ? _self.locale
          : locale // ignore: cast_nullable_to_non_nullable
              as Locale,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as AppException?,
      action: freezed == action
          ? _self.action
          : action // ignore: cast_nullable_to_non_nullable
              as SystemStateAction?,
      isAppActive: null == isAppActive
          ? _self.isAppActive
          : isAppActive // ignore: cast_nullable_to_non_nullable
              as bool,
      appVersion: null == appVersion
          ? _self.appVersion
          : appVersion // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }

  /// Create a copy of SystemState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SystemStateActionCopyWith<$Res>? get action {
    if (_self.action == null) {
      return null;
    }

    return $SystemStateActionCopyWith<$Res>(_self.action!, (value) {
      return _then(_self.copyWith(action: value));
    });
  }
}

/// @nodoc
mixin _$SystemStateAction {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SystemStateAction);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SystemStateAction()';
  }
}

/// @nodoc
class $SystemStateActionCopyWith<$Res> {
  $SystemStateActionCopyWith(
      SystemStateAction _, $Res Function(SystemStateAction) __);
}

/// Adds pattern-matching-related methods to [SystemStateAction].
extension SystemStateActionPatterns on SystemStateAction {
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
    TResult Function(SystemStateActionShowLoading value)? showLoading,
    TResult Function(SystemStateActionChangeTheme value)? changeTheme,
    TResult Function(SystemStateActionChangeLanguage value)? changeLanguage,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case SystemStateActionShowLoading() when showLoading != null:
        return showLoading(_that);
      case SystemStateActionChangeTheme() when changeTheme != null:
        return changeTheme(_that);
      case SystemStateActionChangeLanguage() when changeLanguage != null:
        return changeLanguage(_that);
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
    required TResult Function(SystemStateActionShowLoading value) showLoading,
    required TResult Function(SystemStateActionChangeTheme value) changeTheme,
    required TResult Function(SystemStateActionChangeLanguage value)
        changeLanguage,
  }) {
    final _that = this;
    switch (_that) {
      case SystemStateActionShowLoading():
        return showLoading(_that);
      case SystemStateActionChangeTheme():
        return changeTheme(_that);
      case SystemStateActionChangeLanguage():
        return changeLanguage(_that);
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
    TResult? Function(SystemStateActionShowLoading value)? showLoading,
    TResult? Function(SystemStateActionChangeTheme value)? changeTheme,
    TResult? Function(SystemStateActionChangeLanguage value)? changeLanguage,
  }) {
    final _that = this;
    switch (_that) {
      case SystemStateActionShowLoading() when showLoading != null:
        return showLoading(_that);
      case SystemStateActionChangeTheme() when changeTheme != null:
        return changeTheme(_that);
      case SystemStateActionChangeLanguage() when changeLanguage != null:
        return changeLanguage(_that);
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
    TResult Function(bool isShow)? showLoading,
    TResult Function(ThemeMode themeMode)? changeTheme,
    TResult Function(Locale locale)? changeLanguage,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case SystemStateActionShowLoading() when showLoading != null:
        return showLoading(_that.isShow);
      case SystemStateActionChangeTheme() when changeTheme != null:
        return changeTheme(_that.themeMode);
      case SystemStateActionChangeLanguage() when changeLanguage != null:
        return changeLanguage(_that.locale);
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
    required TResult Function(bool isShow) showLoading,
    required TResult Function(ThemeMode themeMode) changeTheme,
    required TResult Function(Locale locale) changeLanguage,
  }) {
    final _that = this;
    switch (_that) {
      case SystemStateActionShowLoading():
        return showLoading(_that.isShow);
      case SystemStateActionChangeTheme():
        return changeTheme(_that.themeMode);
      case SystemStateActionChangeLanguage():
        return changeLanguage(_that.locale);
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
    TResult? Function(bool isShow)? showLoading,
    TResult? Function(ThemeMode themeMode)? changeTheme,
    TResult? Function(Locale locale)? changeLanguage,
  }) {
    final _that = this;
    switch (_that) {
      case SystemStateActionShowLoading() when showLoading != null:
        return showLoading(_that.isShow);
      case SystemStateActionChangeTheme() when changeTheme != null:
        return changeTheme(_that.themeMode);
      case SystemStateActionChangeLanguage() when changeLanguage != null:
        return changeLanguage(_that.locale);
      case _:
        return null;
    }
  }
}

/// @nodoc

class SystemStateActionShowLoading implements SystemStateAction {
  const SystemStateActionShowLoading({required this.isShow});

  final bool isShow;

  /// Create a copy of SystemStateAction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SystemStateActionShowLoadingCopyWith<SystemStateActionShowLoading>
      get copyWith => _$SystemStateActionShowLoadingCopyWithImpl<
          SystemStateActionShowLoading>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SystemStateActionShowLoading &&
            (identical(other.isShow, isShow) || other.isShow == isShow));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isShow);

  @override
  String toString() {
    return 'SystemStateAction.showLoading(isShow: $isShow)';
  }
}

/// @nodoc
abstract mixin class $SystemStateActionShowLoadingCopyWith<$Res>
    implements $SystemStateActionCopyWith<$Res> {
  factory $SystemStateActionShowLoadingCopyWith(
          SystemStateActionShowLoading value,
          $Res Function(SystemStateActionShowLoading) _then) =
      _$SystemStateActionShowLoadingCopyWithImpl;
  @useResult
  $Res call({bool isShow});
}

/// @nodoc
class _$SystemStateActionShowLoadingCopyWithImpl<$Res>
    implements $SystemStateActionShowLoadingCopyWith<$Res> {
  _$SystemStateActionShowLoadingCopyWithImpl(this._self, this._then);

  final SystemStateActionShowLoading _self;
  final $Res Function(SystemStateActionShowLoading) _then;

  /// Create a copy of SystemStateAction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isShow = null,
  }) {
    return _then(SystemStateActionShowLoading(
      isShow: null == isShow
          ? _self.isShow
          : isShow // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class SystemStateActionChangeTheme implements SystemStateAction {
  const SystemStateActionChangeTheme({required this.themeMode});

  final ThemeMode themeMode;

  /// Create a copy of SystemStateAction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SystemStateActionChangeThemeCopyWith<SystemStateActionChangeTheme>
      get copyWith => _$SystemStateActionChangeThemeCopyWithImpl<
          SystemStateActionChangeTheme>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SystemStateActionChangeTheme &&
            (identical(other.themeMode, themeMode) ||
                other.themeMode == themeMode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, themeMode);

  @override
  String toString() {
    return 'SystemStateAction.changeTheme(themeMode: $themeMode)';
  }
}

/// @nodoc
abstract mixin class $SystemStateActionChangeThemeCopyWith<$Res>
    implements $SystemStateActionCopyWith<$Res> {
  factory $SystemStateActionChangeThemeCopyWith(
          SystemStateActionChangeTheme value,
          $Res Function(SystemStateActionChangeTheme) _then) =
      _$SystemStateActionChangeThemeCopyWithImpl;
  @useResult
  $Res call({ThemeMode themeMode});
}

/// @nodoc
class _$SystemStateActionChangeThemeCopyWithImpl<$Res>
    implements $SystemStateActionChangeThemeCopyWith<$Res> {
  _$SystemStateActionChangeThemeCopyWithImpl(this._self, this._then);

  final SystemStateActionChangeTheme _self;
  final $Res Function(SystemStateActionChangeTheme) _then;

  /// Create a copy of SystemStateAction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? themeMode = null,
  }) {
    return _then(SystemStateActionChangeTheme(
      themeMode: null == themeMode
          ? _self.themeMode
          : themeMode // ignore: cast_nullable_to_non_nullable
              as ThemeMode,
    ));
  }
}

/// @nodoc

class SystemStateActionChangeLanguage implements SystemStateAction {
  const SystemStateActionChangeLanguage({required this.locale});

  final Locale locale;

  /// Create a copy of SystemStateAction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SystemStateActionChangeLanguageCopyWith<SystemStateActionChangeLanguage>
      get copyWith => _$SystemStateActionChangeLanguageCopyWithImpl<
          SystemStateActionChangeLanguage>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SystemStateActionChangeLanguage &&
            (identical(other.locale, locale) || other.locale == locale));
  }

  @override
  int get hashCode => Object.hash(runtimeType, locale);

  @override
  String toString() {
    return 'SystemStateAction.changeLanguage(locale: $locale)';
  }
}

/// @nodoc
abstract mixin class $SystemStateActionChangeLanguageCopyWith<$Res>
    implements $SystemStateActionCopyWith<$Res> {
  factory $SystemStateActionChangeLanguageCopyWith(
          SystemStateActionChangeLanguage value,
          $Res Function(SystemStateActionChangeLanguage) _then) =
      _$SystemStateActionChangeLanguageCopyWithImpl;
  @useResult
  $Res call({Locale locale});
}

/// @nodoc
class _$SystemStateActionChangeLanguageCopyWithImpl<$Res>
    implements $SystemStateActionChangeLanguageCopyWith<$Res> {
  _$SystemStateActionChangeLanguageCopyWithImpl(this._self, this._then);

  final SystemStateActionChangeLanguage _self;
  final $Res Function(SystemStateActionChangeLanguage) _then;

  /// Create a copy of SystemStateAction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? locale = null,
  }) {
    return _then(SystemStateActionChangeLanguage(
      locale: null == locale
          ? _self.locale
          : locale // ignore: cast_nullable_to_non_nullable
              as Locale,
    ));
  }
}

// dart format on
