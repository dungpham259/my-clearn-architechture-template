import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:voice_memory/app_core/di/injection.dart';
import 'package:voice_memory/presentation/globals/global_states/auth/auth_bloc.dart';
import 'package:voice_memory/presentation/globals/global_states/auth/auth_state.dart';
import 'package:voice_memory/presentation/navigation/auth_navigation_guard.dart';
import 'package:voice_memory/presentation/pages/auth/sign_in_page.dart';
import 'package:voice_memory/presentation/pages/auth/sign_up_page.dart';
import 'package:voice_memory/presentation/pages/home/bloc/home_bloc.dart';
import 'package:voice_memory/presentation/pages/home/home_page.dart';
import 'package:voice_memory/presentation/pages/onboarding/onboarding_page.dart';
import 'package:voice_memory/presentation/pages/splash/bloc/splash_bloc.dart';
import 'package:voice_memory/presentation/pages/splash/splash_page.dart';

class GoRouterRefreshStream extends ChangeNotifier {
  StreamSubscription<dynamic>? _subscription;
  bool _disposed = false;

  GoRouterRefreshStream(Stream<dynamic> stream) {
    _subscription = stream.asBroadcastStream().listen(
      (_) {
        if (!_disposed) {
          notifyListeners();
        }
      },
      onError: (error) {
        debugPrint('GoRouterRefreshStream error: $error');
      },
    );
  }

  @override
  void dispose() {
    _disposed = true;
    _subscription?.cancel();
    _subscription = null;
    super.dispose();
  }
}

class AppRouter {
  static GoRouter? _instance;

  static GoRouter create(AuthBloc authBloc) {
    // Singleton pattern to ensure only one instance of GoRouter
    _instance ??= _createRouter(authBloc);
    return _instance!;
  }

  // For testing purposes to reset the router instance
  static void reset() {
    _instance = null;
  }

  static GoRouter _createRouter(AuthBloc authBloc) => GoRouter(
        initialLocation: AppRoutes.splash,
        refreshListenable: GoRouterRefreshStream(authBloc.stream),
        redirect: (context, state) {
          try {
            final authState = authBloc.state;
            return AuthNavigationGuard.shouldRedirect(authState, state);
          } catch (error, stackTrace) {
            debugPrint('Router redirect error: $error');
            debugPrint('Stack trace: $stackTrace');
            return AppRoutes.signIn;
          }
        },
        routes: [
          // Splash Route
          GoRoute(
            path: AppRoutes.splash,
            name: 'splash',
            builder: (context, state) => BlocProvider(
              create: (_) => getIt<SplashBloc>(),
              child: const SplashPage(),
            ),
          ),

          // Onboarding Route
          GoRoute(
            path: AppRoutes.onboarding,
            name: 'onboarding',
            builder: (context, state) => const OnboardingPage(),
          ),

          // Auth Routes
          GoRoute(
            path: AppRoutes.signIn,
            name: 'signIn',
            builder: (context, state) => const SignInPage(),
          ),
          GoRoute(
            path: AppRoutes.signUp,
            name: 'signUp',
            builder: (context, state) => const SignUpPage(),
          ),

          // Main App Routes
          GoRoute(
            path: AppRoutes.home,
            name: 'home',
            builder: (context, state) => BlocProvider(
              create: (_) => getIt<HomeBloc>(),
              child: const HomePage(),
            ),
          ),

          // Recording Detail Route with parameter
          GoRoute(
            path: '${AppRoutes.recordingDetail}/:id',
            name: 'recordingDetail',
            builder: (context, state) {
              // final id = state.pathParameters['id']!;
              // TODO: Implement RecordingDetailPage with id parameter
              return const HomePage(); // Placeholder
            },
          ),

          // Settings Route
          GoRoute(
            path: AppRoutes.settings,
            name: 'settings',
            builder: (context, state) {
              // TODO: Implement SettingsPage
              return const HomePage(); // Placeholder
            },
          ),

          // Profile Route
          GoRoute(
            path: AppRoutes.profile,
            name: 'profile',
            builder: (context, state) {
              // TODO: Implement ProfilePage
              return const HomePage(); // Placeholder
            },
          ),

          // Tags Route
          GoRoute(
            path: AppRoutes.tags,
            name: 'tags',
            builder: (context, state) {
              // TODO: Implement TagsPage
              return const HomePage(); // Placeholder
            },
          ),

          // Search Route
          GoRoute(
            path: AppRoutes.search,
            name: 'search',
            builder: (context, state) {
              // TODO: Implement SearchPage
              return const HomePage(); // Placeholder
            },
          ),

          // Recording Player Route
          GoRoute(
            path: AppRoutes.recordingPlayer,
            name: 'recordingPlayer',
            builder: (context, state) {
              // TODO: Implement RecordingPlayerPage
              return const HomePage(); // Placeholder
            },
          ),

          // Cloud Sync Route
          GoRoute(
            path: AppRoutes.cloudSync,
            name: 'cloudSync',
            builder: (context, state) {
              // TODO: Implement CloudSyncPage
              return const HomePage(); // Placeholder
            },
          ),
        ],
        errorBuilder: (context, state) => _buildErrorPage(context, state, authBloc),
      );

  static Widget _buildErrorPage(BuildContext context, GoRouterState state, AuthBloc authBloc) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 64,
                  color: Colors.red,
                ),
                const SizedBox(height: 24),
                Text(
                  'Oops! Something went wrong',
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  _getErrorMessage(state),
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () => _handleErrorRecovery(context, authBloc),
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => context.go(_getSafeRoute(authBloc.state)),
                      icon: const Icon(Icons.home),
                      label: const Text('Go Home'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static String _getErrorMessage(GoRouterState state) {
    if (state.error != null) {
      return 'Error: ${state.error.toString()}';
    }

    final uri = state.uri.toString();
    if (uri.contains('404') || uri.contains('not-found')) {
      return 'The page you\'re looking for doesn\'t exist.';
    }

    return 'Page not found: $uri';
  }

  static String _getSafeRoute(AuthState authState) {
    switch (authState.status) {
      case AuthStatus.authenticated:
        return authState.shouldShowOnboarding ? AppRoutes.onboarding : AppRoutes.home;
      case AuthStatus.unauthenticated:
      case AuthStatus.error:
        return AppRoutes.signIn;
      case AuthStatus.initial:
      case AuthStatus.loading:
        return AppRoutes.splash;
    }
  }

  static void _handleErrorRecovery(BuildContext context, AuthBloc authBloc) {
    AuthNavigationGuard.resetTracking();

    final safePath = _getSafeRoute(authBloc.state);
    context.go(safePath);
  }
}
