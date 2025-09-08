import 'dart:async';

import 'package:voice_memory/app_core/bases/base_cubit.dart';
import 'package:voice_memory/app_core/exception/app_exception.dart';
import 'package:voice_memory/domain/repositories/auth_repository.dart';
import 'package:voice_memory/presentation/globals/global_states/auth/auth_event.dart';
import 'package:voice_memory/presentation/globals/global_states/auth/auth_state.dart';

class AuthBloc extends BaseCubit<AuthState> {
  final AuthRepository _authRepository;
  StreamSubscription<dynamic>? _authStateSubscription;

  AuthBloc({required AuthRepository authRepository})
      : _authRepository = authRepository,
        super(const AuthState()) {
    _init();
  }

  void add(AuthEvent event) {
    event.when(
      checkAuthStatus: _onCheckAuthStatus,
      signInWithEmail: _onSignInWithEmail,
      signInWithGoogle: _onSignInWithGoogle,
      signUpWithEmail: _onSignUpWithEmail,
      signOut: _onSignOut,
      userChanged: _onUserChanged,
      resetPassword: _onResetPassword,
      updateProfile: _onUpdateProfile,
    );
  }

  void _init() {
    _authStateSubscription = _authRepository.authStateChanges.listen(
      (user) => add(AuthEvent.userChanged(user)),
    );
    add(const AuthEvent.checkAuthStatus());
  }

  Future<void> _onCheckAuthStatus() async {
    emit(state.copyWith(status: AuthStatus.loading));

    try {
      final result = await _authRepository.getCurrentUser();
      result.fold(
        (error) => emit(state.copyWith(
          status: AuthStatus.error,
          error: error,
        )),
        (user) => emit(state.copyWith(
          status: user != null ? AuthStatus.authenticated : AuthStatus.unauthenticated,
          user: user,
        )),
      );
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.error,
        error: UnknownException(message: e.toString()),
      ));
    }
  }

  Future<void> _onSignInWithEmail(String email, String password) async {
    emit(state.copyWith(status: AuthStatus.loading));

    try {
      final result = await _authRepository.signInWithEmail(email, password);
      result.fold(
        (error) => emit(state.copyWith(
          status: AuthStatus.error,
          error: error,
        )),
        (user) => emit(state.copyWith(
          status: AuthStatus.authenticated,
          user: user,
        )),
      );
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.error,
        error: UnknownException(message: e.toString()),
      ));
    }
  }

  Future<void> _onSignInWithGoogle() async {
    emit(state.copyWith(status: AuthStatus.loading));

    try {
      final result = await _authRepository.signInWithGoogle();
      result.fold(
        (error) => emit(state.copyWith(
          status: AuthStatus.error,
          error: error,
        )),
        (user) => emit(state.copyWith(
          status: AuthStatus.authenticated,
          user: user,
        )),
      );
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.error,
        error: UnknownException(message: e.toString()),
      ));
    }
  }

  Future<void> _onSignUpWithEmail(String email, String password, String displayName) async {
    emit(state.copyWith(status: AuthStatus.loading));

    try {
      final result = await _authRepository.signUpWithEmail(email, password, displayName);
      result.fold(
        (error) => emit(state.copyWith(
          status: AuthStatus.error,
          error: error,
        )),
        (user) => emit(state.copyWith(
          status: AuthStatus.authenticated,
          user: user,
        )),
      );
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.error,
        error: UnknownException(message: e.toString()),
      ));
    }
  }

  Future<void> _onSignOut() async {
    emit(state.copyWith(status: AuthStatus.loading));

    try {
      final result = await _authRepository.signOut();
      result.fold(
        (error) => emit(state.copyWith(
          status: AuthStatus.error,
          error: error,
        )),
        (_) => emit(state.copyWith(
          status: AuthStatus.unauthenticated,
          user: null,
        )),
      );
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.error,
        error: UnknownException(message: e.toString()),
      ));
    }
  }

  void _onUserChanged(user) {
    if (user != null) {
      emit(state.copyWith(
        status: AuthStatus.authenticated,
        user: user,
        error: null,
      ));
    } else {
      emit(state.copyWith(
        status: AuthStatus.unauthenticated,
        user: null,
        error: null,
      ));
    }
  }

  Future<void> _onResetPassword(String email) async {
    try {
      await _authRepository.resetPassword(email);
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.error,
        error: UnknownException(message: e.toString()),
      ));
    }
  }

  Future<void> _onUpdateProfile(String? displayName, String? photoUrl) async {
    try {
      await _authRepository.updateProfile(
        displayName: displayName,
        photoUrl: photoUrl,
      );
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.error,
        error: UnknownException(message: e.toString()),
      ));
    }
  }

  @override
  Future<void> close() {
    _authStateSubscription?.cancel();
    return super.close();
  }
}
