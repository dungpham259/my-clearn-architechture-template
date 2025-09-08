import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:voice_memory/app_core/di/injection.dart';
import 'package:voice_memory/presentation/globals/global_states/auth/auth_bloc.dart';
import 'package:voice_memory/presentation/globals/global_states/auth/auth_state.dart';
import 'package:voice_memory/presentation/pages/auth/sign_in_page.dart';
import 'package:voice_memory/presentation/pages/auth/sign_up_page.dart';
import 'package:voice_memory/presentation/pages/home/bloc/home_bloc.dart';
import 'package:voice_memory/presentation/pages/home/home_page.dart';
import 'package:voice_memory/presentation/pages/onboarding/onboarding_page.dart';
import 'package:voice_memory/presentation/pages/splash/bloc/splash_bloc.dart';
import 'package:voice_memory/presentation/pages/splash/splash_page.dart';

class GoRouterRefreshStream extends ChangeNotifier {
  late final StreamSubscription<dynamic> _subscription;

  GoRouterRefreshStream(Stream<dynamic> stream) {
    _subscription = stream.asBroadcastStream().listen((_) {
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

class AppRouter {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String signIn = '/sign-in';
  static const String signUp = '/sign-up';
  static const String home = '/home';
  static const String recordingDetail = '/recording-detail';
  static const String settings = '/settings';
  static const String profile = '/profile';
  static const String tags = '/tags';
  static const String search = '/search';
  static const String recordingPlayer = '/recording-player';
  static const String cloudSync = '/cloud-sync';

  static GoRouter create(AuthBloc authBloc) => GoRouter(
        initialLocation: splash,
        refreshListenable: GoRouterRefreshStream(authBloc.stream),
        redirect: (context, state) {
          final authStatus = authBloc.state.status;

          final String location = state.matchedLocation;
          final bool atSplash = location == splash;
          final bool atAuth = location == signIn || location == signUp || location == onboarding;

          // Keep Splash visible; SplashPage will navigate after a short delay
          if (atSplash) {
            return null;
          }

          switch (authStatus) {
            case AuthStatus.initial:
            case AuthStatus.loading:
              return splash;
            case AuthStatus.authenticated:
              return atAuth ? home : null;
            case AuthStatus.unauthenticated:
              return atAuth ? null : signIn;
            case AuthStatus.error:
              return signIn;
          }
        },
        routes: [
          // Splash Route
          GoRoute(
            path: splash,
            name: 'splash',
            builder: (context, state) => BlocProvider(
              create: (_) => SplashBloc(),
              child: const SplashPage(),
            ),
          ),

          // Onboarding Route
          GoRoute(
            path: onboarding,
            name: 'onboarding',
            builder: (context, state) => const OnboardingPage(),
          ),

          // Auth Routes
          GoRoute(
            path: signIn,
            name: 'signIn',
            builder: (context, state) => const SignInPage(),
          ),
          GoRoute(
            path: signUp,
            name: 'signUp',
            builder: (context, state) => const SignUpPage(),
          ),

          // Main App Routes
          GoRoute(
            path: home,
            name: 'home',
            builder: (context, state) => BlocProvider(
              create: (_) => getIt<HomeBloc>(),
              child: const HomePage(),
            ),
          ),

          // Recording Detail Route with parameter
          GoRoute(
            path: '$recordingDetail/:id',
            name: 'recordingDetail',
            builder: (context, state) {
              // final id = state.pathParameters['id']!;
              // TODO: Implement RecordingDetailPage with id parameter
              return const HomePage(); // Placeholder
            },
          ),

          // Settings Route
          GoRoute(
            path: settings,
            name: 'settings',
            builder: (context, state) {
              // TODO: Implement SettingsPage
              return const HomePage(); // Placeholder
            },
          ),

          // Profile Route
          GoRoute(
            path: profile,
            name: 'profile',
            builder: (context, state) {
              // TODO: Implement ProfilePage
              return const HomePage(); // Placeholder
            },
          ),

          // Tags Route
          GoRoute(
            path: tags,
            name: 'tags',
            builder: (context, state) {
              // TODO: Implement TagsPage
              return const HomePage(); // Placeholder
            },
          ),

          // Search Route
          GoRoute(
            path: search,
            name: 'search',
            builder: (context, state) {
              // TODO: Implement SearchPage
              return const HomePage(); // Placeholder
            },
          ),

          // Recording Player Route
          GoRoute(
            path: recordingPlayer,
            name: 'recordingPlayer',
            builder: (context, state) {
              // TODO: Implement RecordingPlayerPage
              return const HomePage(); // Placeholder
            },
          ),

          // Cloud Sync Route
          GoRoute(
            path: cloudSync,
            name: 'cloudSync',
            builder: (context, state) {
              // TODO: Implement CloudSyncPage
              return const HomePage(); // Placeholder
            },
          ),
        ],
        errorBuilder: (context, state) => Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 64,
                  color: Colors.red,
                ),
                const SizedBox(height: 16),
                Text(
                  'Page not found: ${state.uri}',
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => context.go(home),
                  child: const Text('Go Home'),
                ),
              ],
            ),
          ),
        ),
      );
}
