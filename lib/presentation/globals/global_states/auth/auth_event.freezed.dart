// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuthEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AuthEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AuthEvent()';
  }
}

/// @nodoc
class $AuthEventCopyWith<$Res> {
  $AuthEventCopyWith(AuthEvent _, $Res Function(AuthEvent) __);
}

/// Adds pattern-matching-related methods to [AuthEvent].
extension AuthEventPatterns on AuthEvent {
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
    TResult Function(CheckAuthStatus value)? checkAuthStatus,
    TResult Function(SignInWithEmail value)? signInWithEmail,
    TResult Function(SignInWithGoogle value)? signInWithGoogle,
    TResult Function(SignUpWithEmail value)? signUpWithEmail,
    TResult Function(SignOut value)? signOut,
    TResult Function(UserChanged value)? userChanged,
    TResult Function(ResetPassword value)? resetPassword,
    TResult Function(UpdateProfile value)? updateProfile,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CheckAuthStatus() when checkAuthStatus != null:
        return checkAuthStatus(_that);
      case SignInWithEmail() when signInWithEmail != null:
        return signInWithEmail(_that);
      case SignInWithGoogle() when signInWithGoogle != null:
        return signInWithGoogle(_that);
      case SignUpWithEmail() when signUpWithEmail != null:
        return signUpWithEmail(_that);
      case SignOut() when signOut != null:
        return signOut(_that);
      case UserChanged() when userChanged != null:
        return userChanged(_that);
      case ResetPassword() when resetPassword != null:
        return resetPassword(_that);
      case UpdateProfile() when updateProfile != null:
        return updateProfile(_that);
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
    required TResult Function(CheckAuthStatus value) checkAuthStatus,
    required TResult Function(SignInWithEmail value) signInWithEmail,
    required TResult Function(SignInWithGoogle value) signInWithGoogle,
    required TResult Function(SignUpWithEmail value) signUpWithEmail,
    required TResult Function(SignOut value) signOut,
    required TResult Function(UserChanged value) userChanged,
    required TResult Function(ResetPassword value) resetPassword,
    required TResult Function(UpdateProfile value) updateProfile,
  }) {
    final _that = this;
    switch (_that) {
      case CheckAuthStatus():
        return checkAuthStatus(_that);
      case SignInWithEmail():
        return signInWithEmail(_that);
      case SignInWithGoogle():
        return signInWithGoogle(_that);
      case SignUpWithEmail():
        return signUpWithEmail(_that);
      case SignOut():
        return signOut(_that);
      case UserChanged():
        return userChanged(_that);
      case ResetPassword():
        return resetPassword(_that);
      case UpdateProfile():
        return updateProfile(_that);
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
    TResult? Function(CheckAuthStatus value)? checkAuthStatus,
    TResult? Function(SignInWithEmail value)? signInWithEmail,
    TResult? Function(SignInWithGoogle value)? signInWithGoogle,
    TResult? Function(SignUpWithEmail value)? signUpWithEmail,
    TResult? Function(SignOut value)? signOut,
    TResult? Function(UserChanged value)? userChanged,
    TResult? Function(ResetPassword value)? resetPassword,
    TResult? Function(UpdateProfile value)? updateProfile,
  }) {
    final _that = this;
    switch (_that) {
      case CheckAuthStatus() when checkAuthStatus != null:
        return checkAuthStatus(_that);
      case SignInWithEmail() when signInWithEmail != null:
        return signInWithEmail(_that);
      case SignInWithGoogle() when signInWithGoogle != null:
        return signInWithGoogle(_that);
      case SignUpWithEmail() when signUpWithEmail != null:
        return signUpWithEmail(_that);
      case SignOut() when signOut != null:
        return signOut(_that);
      case UserChanged() when userChanged != null:
        return userChanged(_that);
      case ResetPassword() when resetPassword != null:
        return resetPassword(_that);
      case UpdateProfile() when updateProfile != null:
        return updateProfile(_that);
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
    TResult Function()? checkAuthStatus,
    TResult Function(String email, String password)? signInWithEmail,
    TResult Function()? signInWithGoogle,
    TResult Function(String email, String password, String displayName)?
        signUpWithEmail,
    TResult Function()? signOut,
    TResult Function(User? user)? userChanged,
    TResult Function(String email)? resetPassword,
    TResult Function(String? displayName, String? photoUrl)? updateProfile,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CheckAuthStatus() when checkAuthStatus != null:
        return checkAuthStatus();
      case SignInWithEmail() when signInWithEmail != null:
        return signInWithEmail(_that.email, _that.password);
      case SignInWithGoogle() when signInWithGoogle != null:
        return signInWithGoogle();
      case SignUpWithEmail() when signUpWithEmail != null:
        return signUpWithEmail(_that.email, _that.password, _that.displayName);
      case SignOut() when signOut != null:
        return signOut();
      case UserChanged() when userChanged != null:
        return userChanged(_that.user);
      case ResetPassword() when resetPassword != null:
        return resetPassword(_that.email);
      case UpdateProfile() when updateProfile != null:
        return updateProfile(_that.displayName, _that.photoUrl);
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
    required TResult Function() checkAuthStatus,
    required TResult Function(String email, String password) signInWithEmail,
    required TResult Function() signInWithGoogle,
    required TResult Function(String email, String password, String displayName)
        signUpWithEmail,
    required TResult Function() signOut,
    required TResult Function(User? user) userChanged,
    required TResult Function(String email) resetPassword,
    required TResult Function(String? displayName, String? photoUrl)
        updateProfile,
  }) {
    final _that = this;
    switch (_that) {
      case CheckAuthStatus():
        return checkAuthStatus();
      case SignInWithEmail():
        return signInWithEmail(_that.email, _that.password);
      case SignInWithGoogle():
        return signInWithGoogle();
      case SignUpWithEmail():
        return signUpWithEmail(_that.email, _that.password, _that.displayName);
      case SignOut():
        return signOut();
      case UserChanged():
        return userChanged(_that.user);
      case ResetPassword():
        return resetPassword(_that.email);
      case UpdateProfile():
        return updateProfile(_that.displayName, _that.photoUrl);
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
    TResult? Function()? checkAuthStatus,
    TResult? Function(String email, String password)? signInWithEmail,
    TResult? Function()? signInWithGoogle,
    TResult? Function(String email, String password, String displayName)?
        signUpWithEmail,
    TResult? Function()? signOut,
    TResult? Function(User? user)? userChanged,
    TResult? Function(String email)? resetPassword,
    TResult? Function(String? displayName, String? photoUrl)? updateProfile,
  }) {
    final _that = this;
    switch (_that) {
      case CheckAuthStatus() when checkAuthStatus != null:
        return checkAuthStatus();
      case SignInWithEmail() when signInWithEmail != null:
        return signInWithEmail(_that.email, _that.password);
      case SignInWithGoogle() when signInWithGoogle != null:
        return signInWithGoogle();
      case SignUpWithEmail() when signUpWithEmail != null:
        return signUpWithEmail(_that.email, _that.password, _that.displayName);
      case SignOut() when signOut != null:
        return signOut();
      case UserChanged() when userChanged != null:
        return userChanged(_that.user);
      case ResetPassword() when resetPassword != null:
        return resetPassword(_that.email);
      case UpdateProfile() when updateProfile != null:
        return updateProfile(_that.displayName, _that.photoUrl);
      case _:
        return null;
    }
  }
}

/// @nodoc

class CheckAuthStatus implements AuthEvent {
  const CheckAuthStatus();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CheckAuthStatus);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AuthEvent.checkAuthStatus()';
  }
}

/// @nodoc

class SignInWithEmail implements AuthEvent {
  const SignInWithEmail({required this.email, required this.password});

  final String email;
  final String password;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SignInWithEmailCopyWith<SignInWithEmail> get copyWith =>
      _$SignInWithEmailCopyWithImpl<SignInWithEmail>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SignInWithEmail &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email, password);

  @override
  String toString() {
    return 'AuthEvent.signInWithEmail(email: $email, password: $password)';
  }
}

/// @nodoc
abstract mixin class $SignInWithEmailCopyWith<$Res>
    implements $AuthEventCopyWith<$Res> {
  factory $SignInWithEmailCopyWith(
          SignInWithEmail value, $Res Function(SignInWithEmail) _then) =
      _$SignInWithEmailCopyWithImpl;
  @useResult
  $Res call({String email, String password});
}

/// @nodoc
class _$SignInWithEmailCopyWithImpl<$Res>
    implements $SignInWithEmailCopyWith<$Res> {
  _$SignInWithEmailCopyWithImpl(this._self, this._then);

  final SignInWithEmail _self;
  final $Res Function(SignInWithEmail) _then;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
    Object? password = null,
  }) {
    return _then(SignInWithEmail(
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _self.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class SignInWithGoogle implements AuthEvent {
  const SignInWithGoogle();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SignInWithGoogle);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AuthEvent.signInWithGoogle()';
  }
}

/// @nodoc

class SignUpWithEmail implements AuthEvent {
  const SignUpWithEmail(
      {required this.email, required this.password, required this.displayName});

  final String email;
  final String password;
  final String displayName;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SignUpWithEmailCopyWith<SignUpWithEmail> get copyWith =>
      _$SignUpWithEmailCopyWithImpl<SignUpWithEmail>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SignUpWithEmail &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email, password, displayName);

  @override
  String toString() {
    return 'AuthEvent.signUpWithEmail(email: $email, password: $password, displayName: $displayName)';
  }
}

/// @nodoc
abstract mixin class $SignUpWithEmailCopyWith<$Res>
    implements $AuthEventCopyWith<$Res> {
  factory $SignUpWithEmailCopyWith(
          SignUpWithEmail value, $Res Function(SignUpWithEmail) _then) =
      _$SignUpWithEmailCopyWithImpl;
  @useResult
  $Res call({String email, String password, String displayName});
}

/// @nodoc
class _$SignUpWithEmailCopyWithImpl<$Res>
    implements $SignUpWithEmailCopyWith<$Res> {
  _$SignUpWithEmailCopyWithImpl(this._self, this._then);

  final SignUpWithEmail _self;
  final $Res Function(SignUpWithEmail) _then;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
    Object? password = null,
    Object? displayName = null,
  }) {
    return _then(SignUpWithEmail(
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _self.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: null == displayName
          ? _self.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class SignOut implements AuthEvent {
  const SignOut();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SignOut);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'AuthEvent.signOut()';
  }
}

/// @nodoc

class UserChanged implements AuthEvent {
  const UserChanged(this.user);

  final User? user;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserChangedCopyWith<UserChanged> get copyWith =>
      _$UserChangedCopyWithImpl<UserChanged>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserChanged &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(runtimeType, user);

  @override
  String toString() {
    return 'AuthEvent.userChanged(user: $user)';
  }
}

/// @nodoc
abstract mixin class $UserChangedCopyWith<$Res>
    implements $AuthEventCopyWith<$Res> {
  factory $UserChangedCopyWith(
          UserChanged value, $Res Function(UserChanged) _then) =
      _$UserChangedCopyWithImpl;
  @useResult
  $Res call({User? user});

  $UserCopyWith<$Res>? get user;
}

/// @nodoc
class _$UserChangedCopyWithImpl<$Res> implements $UserChangedCopyWith<$Res> {
  _$UserChangedCopyWithImpl(this._self, this._then);

  final UserChanged _self;
  final $Res Function(UserChanged) _then;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? user = freezed,
  }) {
    return _then(UserChanged(
      freezed == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
    ));
  }

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res>? get user {
    if (_self.user == null) {
      return null;
    }

    return $UserCopyWith<$Res>(_self.user!, (value) {
      return _then(_self.copyWith(user: value));
    });
  }
}

/// @nodoc

class ResetPassword implements AuthEvent {
  const ResetPassword(this.email);

  final String email;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ResetPasswordCopyWith<ResetPassword> get copyWith =>
      _$ResetPasswordCopyWithImpl<ResetPassword>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ResetPassword &&
            (identical(other.email, email) || other.email == email));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email);

  @override
  String toString() {
    return 'AuthEvent.resetPassword(email: $email)';
  }
}

/// @nodoc
abstract mixin class $ResetPasswordCopyWith<$Res>
    implements $AuthEventCopyWith<$Res> {
  factory $ResetPasswordCopyWith(
          ResetPassword value, $Res Function(ResetPassword) _then) =
      _$ResetPasswordCopyWithImpl;
  @useResult
  $Res call({String email});
}

/// @nodoc
class _$ResetPasswordCopyWithImpl<$Res>
    implements $ResetPasswordCopyWith<$Res> {
  _$ResetPasswordCopyWithImpl(this._self, this._then);

  final ResetPassword _self;
  final $Res Function(ResetPassword) _then;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
  }) {
    return _then(ResetPassword(
      null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class UpdateProfile implements AuthEvent {
  const UpdateProfile({this.displayName, this.photoUrl});

  final String? displayName;
  final String? photoUrl;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateProfileCopyWith<UpdateProfile> get copyWith =>
      _$UpdateProfileCopyWithImpl<UpdateProfile>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateProfile &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.photoUrl, photoUrl) ||
                other.photoUrl == photoUrl));
  }

  @override
  int get hashCode => Object.hash(runtimeType, displayName, photoUrl);

  @override
  String toString() {
    return 'AuthEvent.updateProfile(displayName: $displayName, photoUrl: $photoUrl)';
  }
}

/// @nodoc
abstract mixin class $UpdateProfileCopyWith<$Res>
    implements $AuthEventCopyWith<$Res> {
  factory $UpdateProfileCopyWith(
          UpdateProfile value, $Res Function(UpdateProfile) _then) =
      _$UpdateProfileCopyWithImpl;
  @useResult
  $Res call({String? displayName, String? photoUrl});
}

/// @nodoc
class _$UpdateProfileCopyWithImpl<$Res>
    implements $UpdateProfileCopyWith<$Res> {
  _$UpdateProfileCopyWithImpl(this._self, this._then);

  final UpdateProfile _self;
  final $Res Function(UpdateProfile) _then;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? displayName = freezed,
    Object? photoUrl = freezed,
  }) {
    return _then(UpdateProfile(
      displayName: freezed == displayName
          ? _self.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      photoUrl: freezed == photoUrl
          ? _self.photoUrl
          : photoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
