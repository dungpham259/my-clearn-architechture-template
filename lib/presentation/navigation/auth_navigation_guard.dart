import 'package:go_router/go_router.dart';
import 'package:voice_memory/presentation/globals/global_states/auth/auth_state.dart';

/// Simple navigation guard for authentication-based routing
class AuthNavigationGuard {
  AuthNavigationGuard._();

  /// Main entry point for auth-based redirects
  static String? shouldRedirect(AuthState authState, GoRouterState routerState) {
    final location = routerState.matchedLocation;
    
    // Always allow splash
    if (location == AppRoutes.splash) return null;
    
    final isPublicRoute = AppRoutes.isPublicRoute(location);
    
    switch (authState.status) {
      case AuthStatus.initial:
      case AuthStatus.loading:
        return AppRoutes.splash;
        
      case AuthStatus.authenticated:
        // Show onboarding if needed
        if (authState.shouldShowOnboarding && location != AppRoutes.onboarding) {
          return AppRoutes.onboarding;
        }
        // Redirect away from auth pages
        if (location == AppRoutes.signIn || location == AppRoutes.signUp) {
          return AppRoutes.home;
        }
        return null;
        
      case AuthStatus.unauthenticated:
      case AuthStatus.error:
        return isPublicRoute ? null : AppRoutes.signIn;
    }
  }

  /// Reset tracking for error recovery
  static void resetTracking() {
    // Simple implementation - no complex tracking needed
  }
}

/// Centralized route constants
class AppRoutes {
  AppRoutes._();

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

  /// Public routes that don't require authentication
  static const List<String> _publicRoutes = [
    splash,
    onboarding, 
    signIn,
    signUp,
  ];

  /// Check if route is public
  static bool isPublicRoute(String route) => _publicRoutes.contains(route);
}