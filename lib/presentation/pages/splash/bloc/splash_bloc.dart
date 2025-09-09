import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voice_memory/app_core/bases/base_bloc.dart';
import 'package:voice_memory/app_core/di/injection.dart';
import 'package:voice_memory/presentation/globals/global_states/auth/auth_bloc.dart';
import 'package:voice_memory/presentation/globals/global_states/auth/auth_state.dart';
import 'package:voice_memory/presentation/pages/splash/bloc/splash_event.dart';
import 'package:voice_memory/presentation/pages/splash/bloc/splash_state.dart';

class SplashBloc extends BaseBloc<SplashEvent, SplashState> {
  final AuthBloc _authBloc;
  Timer? _timer;

  SplashBloc({AuthBloc? authBloc})
      : _authBloc = authBloc ?? getIt<AuthBloc>(),
        super(const SplashState.initial()) {
    on<SplashStarted>(_onStarted);
    on<NavigateToHome>(_onNavigateToHome);
    on<NavigateToSignIn>(_onNavigateToSignIn);
  }

  void _onStarted(SplashStarted event, Emitter<SplashState> emit) {
    _timer?.cancel();
    _timer = Timer(const Duration(seconds: 2), _decideNavigation);
  }

  void _decideNavigation() {
    final status = _authBloc.state.status;
    switch (status) {
      case AuthStatus.authenticated:
        add(const SplashEvent.navigateToHome());
        break;
      case AuthStatus.unauthenticated:
      case AuthStatus.error:
        add(const SplashEvent.navigateToSignIn());
        break;
      case AuthStatus.initial:
      case AuthStatus.loading:
        // do nothing; router will handle later updates
        break;
    }
  }

  void _onNavigateToHome(NavigateToHome event, Emitter<SplashState> emit) {
    emit(const SplashState.navigateToHome());
  }

  void _onNavigateToSignIn(NavigateToSignIn event, Emitter<SplashState> emit) {
    emit(const SplashState.navigateToSignIn());
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
