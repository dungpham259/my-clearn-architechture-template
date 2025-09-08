import 'package:dartz/dartz.dart';
import 'package:voice_memory/app_core/exception/app_exception.dart';
import 'package:voice_memory/domain/entities/user.dart';

abstract class AuthRepository {
  Future<Either<AppException, User>> signInWithEmail(String email, String password);

  Future<Either<AppException, User>> signInWithGoogle();

  Future<Either<AppException, User>> signUpWithEmail(
      String email, String password, String displayName);

  Future<Either<AppException, Unit>> signOut();

  Future<Either<AppException, Unit>> resetPassword(String email);

  Future<Either<AppException, User?>> getCurrentUser();

  Stream<User?> get authStateChanges;

  Future<Either<AppException, Unit>> updateProfile({
    String? displayName,
    String? photoUrl,
  });

  Future<Either<AppException, Unit>> deleteAccount();
}
