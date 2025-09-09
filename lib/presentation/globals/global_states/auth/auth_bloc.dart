import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:voice_memory/app_core/bases/base_bloc.dart';
import 'package:voice_memory/app_core/exception/app_exception.dart';
import 'package:voice_memory/domain/repositories/auth_repository.dart';
import 'package:voice_memory/presentation/globals/global_states/auth/auth_event.dart';
import 'package:voice_memory/presentation/globals/global_states/auth/auth_state.dart';

@lazySingleton
class AuthBloc extends BaseBloc<AuthEvent, AuthState> {
  final AuthRepository _authRepository;
  StreamSubscription<dynamic>? _authStateSubscription;

  AuthBloc({required AuthRepository authRepository})
      : _authRepository = authRepository,
        super(const AuthState()) {
    on<CheckAuthStatus>(_onCheckAuthStatus);
    on<SignInWithEmail>(_onSignInWithEmail);
    on<SignInWithGoogle>(_onSignInWithGoogle);
    on<SignUpWithEmail>(_onSignUpWithEmail);
    on<SignOut>(_onSignOut);
    on<UserChanged>(_onUserChanged);
    on<ResetPassword>(_onResetPassword);
    on<UpdateProfile>(_onUpdateProfile);
    _init();
  }

  void _init() {
    _authStateSubscription = _authRepository.authStateChanges.listen(
      (user) => add(AuthEvent.userChanged(user)),
    );
    add(const AuthEvent.checkAuthStatus());
  }

  Future<void> _onCheckAuthStatus(CheckAuthStatus event, Emitter<AuthState> emit) async {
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

  Future<void> _onSignInWithEmail(SignInWithEmail event, Emitter<AuthState> emit) async {
    await runBlocCatching(
      action: () async {
        showLoading();
        final result = await _authRepository.signInWithEmail(event.email, event.password);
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
      },
      onError: (e, s) {
        emit(state.copyWith(
          status: AuthStatus.error,
          error: UnknownException(message: e.toString()),
        ));
      },
      onFinally: hideLoading,
    );
  }

  Future<void> _onSignInWithGoogle(SignInWithGoogle event, Emitter<AuthState> emit) async {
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

  Future<void> _onSignUpWithEmail(SignUpWithEmail event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStatus.loading));

    try {
      final result =
          await _authRepository.signUpWithEmail(event.email, event.password, event.displayName);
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

  Future<void> _onSignOut(SignOut event, Emitter<AuthState> emit) async {
    await runBlocCatching(
        action: () async {
          showLoading();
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
        },
        onError: (e, s) {
          emit(state.copyWith(
            status: AuthStatus.error,
            error: UnknownException(message: e.toString()),
          ));
        },
        onFinally: hideLoading);
  }

  void _onUserChanged(UserChanged event, Emitter<AuthState> emit) {
    if (event.user != null) {
      emit(state.copyWith(
        status: AuthStatus.authenticated,
        user: event.user,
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

  Future<void> _onResetPassword(ResetPassword event, Emitter<AuthState> emit) async {
    try {
      await _authRepository.resetPassword(event.email);
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.error,
        error: UnknownException(message: e.toString()),
      ));
    }
  }

  Future<void> _onUpdateProfile(UpdateProfile event, Emitter<AuthState> emit) async {
    try {
      await _authRepository.updateProfile(
        displayName: event.displayName,
        photoUrl: event.photoUrl,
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
