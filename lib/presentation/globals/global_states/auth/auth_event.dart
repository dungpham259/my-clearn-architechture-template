import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:voice_memory/domain/entities/user.dart';

part 'auth_event.freezed.dart';

@freezed
abstract class AuthEvent with _$AuthEvent {
  const factory AuthEvent.checkAuthStatus() = CheckAuthStatus;

  const factory AuthEvent.signInWithEmail({
    required String email,
    required String password,
  }) = SignInWithEmail;

  const factory AuthEvent.signInWithGoogle() = SignInWithGoogle;

  const factory AuthEvent.signUpWithEmail({
    required String email,
    required String password,
    required String displayName,
  }) = SignUpWithEmail;

  const factory AuthEvent.signOut() = SignOut;

  const factory AuthEvent.userChanged(User? user) = UserChanged;

  const factory AuthEvent.resetPassword(String email) = ResetPassword;

  const factory AuthEvent.updateProfile({
    String? displayName,
    String? photoUrl,
  }) = UpdateProfile;
}
