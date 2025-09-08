// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'system_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SystemEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SystemEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SystemEvent()';
  }
}

/// @nodoc
class $SystemEventCopyWith<$Res> {
  $SystemEventCopyWith(SystemEvent _, $Res Function(SystemEvent) __);
}

/// Adds pattern-matching-related methods to [SystemEvent].
extension SystemEventPatterns on SystemEvent {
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
    TResult Function(SystemThemeChanged value)? themeChanged,
    TResult Function(SystemLanguageChanged value)? languageChanged,
    TResult Function(SystemErrorOccurred value)? errorOccurred,
    TResult Function(SystemEventResetAction value)? resetAction,
    TResult Function(SystemEventHandleCommonCase value)? handleCommonCase,
    TResult Function(SystemEventUpdateAppActive value)? updateAppActive,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case SystemThemeChanged() when themeChanged != null:
        return themeChanged(_that);
      case SystemLanguageChanged() when languageChanged != null:
        return languageChanged(_that);
      case SystemErrorOccurred() when errorOccurred != null:
        return errorOccurred(_that);
      case SystemEventResetAction() when resetAction != null:
        return resetAction(_that);
      case SystemEventHandleCommonCase() when handleCommonCase != null:
        return handleCommonCase(_that);
      case SystemEventUpdateAppActive() when updateAppActive != null:
        return updateAppActive(_that);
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
    required TResult Function(SystemThemeChanged value) themeChanged,
    required TResult Function(SystemLanguageChanged value) languageChanged,
    required TResult Function(SystemErrorOccurred value) errorOccurred,
    required TResult Function(SystemEventResetAction value) resetAction,
    required TResult Function(SystemEventHandleCommonCase value)
        handleCommonCase,
    required TResult Function(SystemEventUpdateAppActive value) updateAppActive,
  }) {
    final _that = this;
    switch (_that) {
      case SystemThemeChanged():
        return themeChanged(_that);
      case SystemLanguageChanged():
        return languageChanged(_that);
      case SystemErrorOccurred():
        return errorOccurred(_that);
      case SystemEventResetAction():
        return resetAction(_that);
      case SystemEventHandleCommonCase():
        return handleCommonCase(_that);
      case SystemEventUpdateAppActive():
        return updateAppActive(_that);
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
    TResult? Function(SystemThemeChanged value)? themeChanged,
    TResult? Function(SystemLanguageChanged value)? languageChanged,
    TResult? Function(SystemErrorOccurred value)? errorOccurred,
    TResult? Function(SystemEventResetAction value)? resetAction,
    TResult? Function(SystemEventHandleCommonCase value)? handleCommonCase,
    TResult? Function(SystemEventUpdateAppActive value)? updateAppActive,
  }) {
    final _that = this;
    switch (_that) {
      case SystemThemeChanged() when themeChanged != null:
        return themeChanged(_that);
      case SystemLanguageChanged() when languageChanged != null:
        return languageChanged(_that);
      case SystemErrorOccurred() when errorOccurred != null:
        return errorOccurred(_that);
      case SystemEventResetAction() when resetAction != null:
        return resetAction(_that);
      case SystemEventHandleCommonCase() when handleCommonCase != null:
        return handleCommonCase(_that);
      case SystemEventUpdateAppActive() when updateAppActive != null:
        return updateAppActive(_that);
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
    TResult Function(ThemeMode themeMode)? themeChanged,
    TResult Function(Locale locale)? languageChanged,
    TResult Function(AppException error)? errorOccurred,
    TResult Function()? resetAction,
    TResult Function(SystemEventCommonCaseType type)? handleCommonCase,
    TResult Function(bool isActive)? updateAppActive,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case SystemThemeChanged() when themeChanged != null:
        return themeChanged(_that.themeMode);
      case SystemLanguageChanged() when languageChanged != null:
        return languageChanged(_that.locale);
      case SystemErrorOccurred() when errorOccurred != null:
        return errorOccurred(_that.error);
      case SystemEventResetAction() when resetAction != null:
        return resetAction();
      case SystemEventHandleCommonCase() when handleCommonCase != null:
        return handleCommonCase(_that.type);
      case SystemEventUpdateAppActive() when updateAppActive != null:
        return updateAppActive(_that.isActive);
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
    required TResult Function(ThemeMode themeMode) themeChanged,
    required TResult Function(Locale locale) languageChanged,
    required TResult Function(AppException error) errorOccurred,
    required TResult Function() resetAction,
    required TResult Function(SystemEventCommonCaseType type) handleCommonCase,
    required TResult Function(bool isActive) updateAppActive,
  }) {
    final _that = this;
    switch (_that) {
      case SystemThemeChanged():
        return themeChanged(_that.themeMode);
      case SystemLanguageChanged():
        return languageChanged(_that.locale);
      case SystemErrorOccurred():
        return errorOccurred(_that.error);
      case SystemEventResetAction():
        return resetAction();
      case SystemEventHandleCommonCase():
        return handleCommonCase(_that.type);
      case SystemEventUpdateAppActive():
        return updateAppActive(_that.isActive);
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
    TResult? Function(ThemeMode themeMode)? themeChanged,
    TResult? Function(Locale locale)? languageChanged,
    TResult? Function(AppException error)? errorOccurred,
    TResult? Function()? resetAction,
    TResult? Function(SystemEventCommonCaseType type)? handleCommonCase,
    TResult? Function(bool isActive)? updateAppActive,
  }) {
    final _that = this;
    switch (_that) {
      case SystemThemeChanged() when themeChanged != null:
        return themeChanged(_that.themeMode);
      case SystemLanguageChanged() when languageChanged != null:
        return languageChanged(_that.locale);
      case SystemErrorOccurred() when errorOccurred != null:
        return errorOccurred(_that.error);
      case SystemEventResetAction() when resetAction != null:
        return resetAction();
      case SystemEventHandleCommonCase() when handleCommonCase != null:
        return handleCommonCase(_that.type);
      case SystemEventUpdateAppActive() when updateAppActive != null:
        return updateAppActive(_that.isActive);
      case _:
        return null;
    }
  }
}

/// @nodoc

class SystemThemeChanged implements SystemEvent {
  const SystemThemeChanged(this.themeMode);

  final ThemeMode themeMode;

  /// Create a copy of SystemEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SystemThemeChangedCopyWith<SystemThemeChanged> get copyWith =>
      _$SystemThemeChangedCopyWithImpl<SystemThemeChanged>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SystemThemeChanged &&
            (identical(other.themeMode, themeMode) ||
                other.themeMode == themeMode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, themeMode);

  @override
  String toString() {
    return 'SystemEvent.themeChanged(themeMode: $themeMode)';
  }
}

/// @nodoc
abstract mixin class $SystemThemeChangedCopyWith<$Res>
    implements $SystemEventCopyWith<$Res> {
  factory $SystemThemeChangedCopyWith(
          SystemThemeChanged value, $Res Function(SystemThemeChanged) _then) =
      _$SystemThemeChangedCopyWithImpl;
  @useResult
  $Res call({ThemeMode themeMode});
}

/// @nodoc
class _$SystemThemeChangedCopyWithImpl<$Res>
    implements $SystemThemeChangedCopyWith<$Res> {
  _$SystemThemeChangedCopyWithImpl(this._self, this._then);

  final SystemThemeChanged _self;
  final $Res Function(SystemThemeChanged) _then;

  /// Create a copy of SystemEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? themeMode = null,
  }) {
    return _then(SystemThemeChanged(
      null == themeMode
          ? _self.themeMode
          : themeMode // ignore: cast_nullable_to_non_nullable
              as ThemeMode,
    ));
  }
}

/// @nodoc

class SystemLanguageChanged implements SystemEvent {
  const SystemLanguageChanged(this.locale);

  final Locale locale;

  /// Create a copy of SystemEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SystemLanguageChangedCopyWith<SystemLanguageChanged> get copyWith =>
      _$SystemLanguageChangedCopyWithImpl<SystemLanguageChanged>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SystemLanguageChanged &&
            (identical(other.locale, locale) || other.locale == locale));
  }

  @override
  int get hashCode => Object.hash(runtimeType, locale);

  @override
  String toString() {
    return 'SystemEvent.languageChanged(locale: $locale)';
  }
}

/// @nodoc
abstract mixin class $SystemLanguageChangedCopyWith<$Res>
    implements $SystemEventCopyWith<$Res> {
  factory $SystemLanguageChangedCopyWith(SystemLanguageChanged value,
          $Res Function(SystemLanguageChanged) _then) =
      _$SystemLanguageChangedCopyWithImpl;
  @useResult
  $Res call({Locale locale});
}

/// @nodoc
class _$SystemLanguageChangedCopyWithImpl<$Res>
    implements $SystemLanguageChangedCopyWith<$Res> {
  _$SystemLanguageChangedCopyWithImpl(this._self, this._then);

  final SystemLanguageChanged _self;
  final $Res Function(SystemLanguageChanged) _then;

  /// Create a copy of SystemEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? locale = null,
  }) {
    return _then(SystemLanguageChanged(
      null == locale
          ? _self.locale
          : locale // ignore: cast_nullable_to_non_nullable
              as Locale,
    ));
  }
}

/// @nodoc

class SystemErrorOccurred implements SystemEvent {
  const SystemErrorOccurred(this.error);

  final AppException error;

  /// Create a copy of SystemEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SystemErrorOccurredCopyWith<SystemErrorOccurred> get copyWith =>
      _$SystemErrorOccurredCopyWithImpl<SystemErrorOccurred>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SystemErrorOccurred &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error);

  @override
  String toString() {
    return 'SystemEvent.errorOccurred(error: $error)';
  }
}

/// @nodoc
abstract mixin class $SystemErrorOccurredCopyWith<$Res>
    implements $SystemEventCopyWith<$Res> {
  factory $SystemErrorOccurredCopyWith(
          SystemErrorOccurred value, $Res Function(SystemErrorOccurred) _then) =
      _$SystemErrorOccurredCopyWithImpl;
  @useResult
  $Res call({AppException error});
}

/// @nodoc
class _$SystemErrorOccurredCopyWithImpl<$Res>
    implements $SystemErrorOccurredCopyWith<$Res> {
  _$SystemErrorOccurredCopyWithImpl(this._self, this._then);

  final SystemErrorOccurred _self;
  final $Res Function(SystemErrorOccurred) _then;

  /// Create a copy of SystemEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = null,
  }) {
    return _then(SystemErrorOccurred(
      null == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as AppException,
    ));
  }
}

/// @nodoc

class SystemEventResetAction implements SystemEvent {
  const SystemEventResetAction();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SystemEventResetAction);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SystemEvent.resetAction()';
  }
}

/// @nodoc

class SystemEventHandleCommonCase implements SystemEvent {
  const SystemEventHandleCommonCase({required this.type});

  final SystemEventCommonCaseType type;

  /// Create a copy of SystemEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SystemEventHandleCommonCaseCopyWith<SystemEventHandleCommonCase>
      get copyWith => _$SystemEventHandleCommonCaseCopyWithImpl<
          SystemEventHandleCommonCase>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SystemEventHandleCommonCase &&
            (identical(other.type, type) || other.type == type));
  }

  @override
  int get hashCode => Object.hash(runtimeType, type);

  @override
  String toString() {
    return 'SystemEvent.handleCommonCase(type: $type)';
  }
}

/// @nodoc
abstract mixin class $SystemEventHandleCommonCaseCopyWith<$Res>
    implements $SystemEventCopyWith<$Res> {
  factory $SystemEventHandleCommonCaseCopyWith(
          SystemEventHandleCommonCase value,
          $Res Function(SystemEventHandleCommonCase) _then) =
      _$SystemEventHandleCommonCaseCopyWithImpl;
  @useResult
  $Res call({SystemEventCommonCaseType type});

  $SystemEventCommonCaseTypeCopyWith<$Res> get type;
}

/// @nodoc
class _$SystemEventHandleCommonCaseCopyWithImpl<$Res>
    implements $SystemEventHandleCommonCaseCopyWith<$Res> {
  _$SystemEventHandleCommonCaseCopyWithImpl(this._self, this._then);

  final SystemEventHandleCommonCase _self;
  final $Res Function(SystemEventHandleCommonCase) _then;

  /// Create a copy of SystemEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? type = null,
  }) {
    return _then(SystemEventHandleCommonCase(
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as SystemEventCommonCaseType,
    ));
  }

  /// Create a copy of SystemEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SystemEventCommonCaseTypeCopyWith<$Res> get type {
    return $SystemEventCommonCaseTypeCopyWith<$Res>(_self.type, (value) {
      return _then(_self.copyWith(type: value));
    });
  }
}

/// @nodoc

class SystemEventUpdateAppActive implements SystemEvent {
  const SystemEventUpdateAppActive(this.isActive);

  final bool isActive;

  /// Create a copy of SystemEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SystemEventUpdateAppActiveCopyWith<SystemEventUpdateAppActive>
      get copyWith =>
          _$SystemEventUpdateAppActiveCopyWithImpl<SystemEventUpdateAppActive>(
              this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SystemEventUpdateAppActive &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isActive);

  @override
  String toString() {
    return 'SystemEvent.updateAppActive(isActive: $isActive)';
  }
}

/// @nodoc
abstract mixin class $SystemEventUpdateAppActiveCopyWith<$Res>
    implements $SystemEventCopyWith<$Res> {
  factory $SystemEventUpdateAppActiveCopyWith(SystemEventUpdateAppActive value,
          $Res Function(SystemEventUpdateAppActive) _then) =
      _$SystemEventUpdateAppActiveCopyWithImpl;
  @useResult
  $Res call({bool isActive});
}

/// @nodoc
class _$SystemEventUpdateAppActiveCopyWithImpl<$Res>
    implements $SystemEventUpdateAppActiveCopyWith<$Res> {
  _$SystemEventUpdateAppActiveCopyWithImpl(this._self, this._then);

  final SystemEventUpdateAppActive _self;
  final $Res Function(SystemEventUpdateAppActive) _then;

  /// Create a copy of SystemEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isActive = null,
  }) {
    return _then(SystemEventUpdateAppActive(
      null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
mixin _$SystemEventCommonCaseType {
  bool get isShow;

  /// Create a copy of SystemEventCommonCaseType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SystemEventCommonCaseTypeCopyWith<SystemEventCommonCaseType> get copyWith =>
      _$SystemEventCommonCaseTypeCopyWithImpl<SystemEventCommonCaseType>(
          this as SystemEventCommonCaseType, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SystemEventCommonCaseType &&
            (identical(other.isShow, isShow) || other.isShow == isShow));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isShow);

  @override
  String toString() {
    return 'SystemEventCommonCaseType(isShow: $isShow)';
  }
}

/// @nodoc
abstract mixin class $SystemEventCommonCaseTypeCopyWith<$Res> {
  factory $SystemEventCommonCaseTypeCopyWith(SystemEventCommonCaseType value,
          $Res Function(SystemEventCommonCaseType) _then) =
      _$SystemEventCommonCaseTypeCopyWithImpl;
  @useResult
  $Res call({bool isShow});
}

/// @nodoc
class _$SystemEventCommonCaseTypeCopyWithImpl<$Res>
    implements $SystemEventCommonCaseTypeCopyWith<$Res> {
  _$SystemEventCommonCaseTypeCopyWithImpl(this._self, this._then);

  final SystemEventCommonCaseType _self;
  final $Res Function(SystemEventCommonCaseType) _then;

  /// Create a copy of SystemEventCommonCaseType
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isShow = null,
  }) {
    return _then(_self.copyWith(
      isShow: null == isShow
          ? _self.isShow
          : isShow // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [SystemEventCommonCaseType].
extension SystemEventCommonCaseTypePatterns on SystemEventCommonCaseType {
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
    TResult Function(SystemEventCommonCaseOnShowLoading value)? showLoading,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case SystemEventCommonCaseOnShowLoading() when showLoading != null:
        return showLoading(_that);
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
    required TResult Function(SystemEventCommonCaseOnShowLoading value)
        showLoading,
  }) {
    final _that = this;
    switch (_that) {
      case SystemEventCommonCaseOnShowLoading():
        return showLoading(_that);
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
    TResult? Function(SystemEventCommonCaseOnShowLoading value)? showLoading,
  }) {
    final _that = this;
    switch (_that) {
      case SystemEventCommonCaseOnShowLoading() when showLoading != null:
        return showLoading(_that);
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
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case SystemEventCommonCaseOnShowLoading() when showLoading != null:
        return showLoading(_that.isShow);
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
  }) {
    final _that = this;
    switch (_that) {
      case SystemEventCommonCaseOnShowLoading():
        return showLoading(_that.isShow);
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
  }) {
    final _that = this;
    switch (_that) {
      case SystemEventCommonCaseOnShowLoading() when showLoading != null:
        return showLoading(_that.isShow);
      case _:
        return null;
    }
  }
}

/// @nodoc

class SystemEventCommonCaseOnShowLoading implements SystemEventCommonCaseType {
  const SystemEventCommonCaseOnShowLoading({required this.isShow});

  @override
  final bool isShow;

  /// Create a copy of SystemEventCommonCaseType
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SystemEventCommonCaseOnShowLoadingCopyWith<
          SystemEventCommonCaseOnShowLoading>
      get copyWith => _$SystemEventCommonCaseOnShowLoadingCopyWithImpl<
          SystemEventCommonCaseOnShowLoading>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SystemEventCommonCaseOnShowLoading &&
            (identical(other.isShow, isShow) || other.isShow == isShow));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isShow);

  @override
  String toString() {
    return 'SystemEventCommonCaseType.showLoading(isShow: $isShow)';
  }
}

/// @nodoc
abstract mixin class $SystemEventCommonCaseOnShowLoadingCopyWith<$Res>
    implements $SystemEventCommonCaseTypeCopyWith<$Res> {
  factory $SystemEventCommonCaseOnShowLoadingCopyWith(
          SystemEventCommonCaseOnShowLoading value,
          $Res Function(SystemEventCommonCaseOnShowLoading) _then) =
      _$SystemEventCommonCaseOnShowLoadingCopyWithImpl;
  @override
  @useResult
  $Res call({bool isShow});
}

/// @nodoc
class _$SystemEventCommonCaseOnShowLoadingCopyWithImpl<$Res>
    implements $SystemEventCommonCaseOnShowLoadingCopyWith<$Res> {
  _$SystemEventCommonCaseOnShowLoadingCopyWithImpl(this._self, this._then);

  final SystemEventCommonCaseOnShowLoading _self;
  final $Res Function(SystemEventCommonCaseOnShowLoading) _then;

  /// Create a copy of SystemEventCommonCaseType
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isShow = null,
  }) {
    return _then(SystemEventCommonCaseOnShowLoading(
      isShow: null == isShow
          ? _self.isShow
          : isShow // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
