import 'dart:async';

import 'package:voice_memory/app_core/bases/base_cubit.dart';
import 'package:voice_memory/app_core/di/injection.dart';
import 'package:voice_memory/presentation/globals/global_states/auth/auth_bloc.dart';
import 'package:voice_memory/presentation/globals/global_states/auth/auth_state.dart';
import 'package:voice_memory/presentation/pages/splash/bloc/splash_event.dart';
import 'package:voice_memory/presentation/pages/splash/bloc/splash_state.dart';

class SplashBloc extends BaseCubit<SplashState> {
  final AuthBloc _authBloc;
  Timer? _timer;

  SplashBloc({AuthBloc? authBloc})
      : _authBloc = authBloc ?? getIt<AuthBloc>(),
        super(const SplashState.initial());

  void add(SplashEvent event) {
    event.when(
      started: _onStarted,
    );
  }

  void _onStarted() {
    _timer?.cancel();
    _timer = Timer(const Duration(seconds: 2), _decideNavigation);
  }

  void _decideNavigation() {
    final status = _authBloc.state.status;
    switch (status) {
      case AuthStatus.authenticated:
        emit(const SplashState.navigateToHome());
        break;
      case AuthStatus.unauthenticated:
      case AuthStatus.error:
        emit(const SplashState.navigateToSignIn());
        break;
      case AuthStatus.initial:
      case AuthStatus.loading:
        // do nothing; router will handle later updates
        break;
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
