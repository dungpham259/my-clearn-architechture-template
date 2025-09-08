import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:voice_memory/app_core/exception/app_exception.dart';
import 'package:voice_memory/domain/entities/user.dart';

part 'auth_state.freezed.dart';

enum AuthStatus {
  initial,
  loading,
  authenticated,
  unauthenticated,
  error,
}

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    @Default(AuthStatus.initial) AuthStatus status,
    User? user,
    @Default(false) bool isFirstTime,
    @Default(false) bool shouldShowOnboarding,
    AppException? error,
  }) = _AuthState;
}
