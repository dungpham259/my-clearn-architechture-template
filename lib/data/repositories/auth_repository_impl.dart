import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:voice_memory/app_core/exception/app_exception.dart';
import 'package:voice_memory/data/data_sources/local/local_data_source.dart';
import 'package:voice_memory/data/data_sources/network/firebase_data_source.dart';
import 'package:voice_memory/data/data_sources/network/models/responses/user_response.dart';
import 'package:voice_memory/domain/entities/user.dart';
import 'package:voice_memory/domain/repositories/auth_repository.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final FirebaseDataSource remoteDataSource;
  final LocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<AppException, User>> signInWithEmail(String email, String password) async {
    try {
      final userResponse = await remoteDataSource.signInWithEmail(email, password);
      final user = userResponse.toEntity();
      await localDataSource.saveUser(user);
      return Right(user);
    } catch (e) {
      return Left(AuthException(
        message: 'Failed to sign in: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<AppException, User>> signInWithGoogle() async {
    try {
      final userResponse = await remoteDataSource.signInWithGoogle();
      final user = userResponse.toEntity();
      await localDataSource.saveUser(user);
      return Right(user);
    } catch (e) {
      return Left(AuthException(
        message: 'Failed to sign in with Google: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<AppException, User>> signUpWithEmail(
      String email, String password, String displayName) async {
    try {
      final userResponse = await remoteDataSource.signUpWithEmail(email, password, displayName);
      final user = userResponse.toEntity();
      await localDataSource.saveUser(user);
      return Right(user);
    } catch (e) {
      return Left(AuthException(
        message: 'Failed to sign up: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<AppException, Unit>> signOut() async {
    try {
      await remoteDataSource.signOut();
      await localDataSource.deleteUser();
      return const Right(unit);
    } catch (e) {
      return Left(AuthException(
        message: 'Failed to sign out: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<AppException, Unit>> resetPassword(String email) async {
    try {
      await remoteDataSource.resetPassword(email);
      return const Right(unit);
    } catch (e) {
      return Left(AuthException(
        message: 'Failed to reset password: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<AppException, User?>> getCurrentUser() async {
    try {
      // Try to get from local first
      var user = await localDataSource.getCurrentUser();

      // If not found locally, get from remote
      if (user == null) {
        final userResponse = await remoteDataSource.getCurrentUser();
        if (userResponse != null) {
          user = userResponse.toEntity();
          await localDataSource.saveUser(user);
        }
      }

      return Right(user);
    } catch (e) {
      return Left(AuthException(
        message: 'Failed to get current user: ${e.toString()}',
      ));
    }
  }

  @override
  Stream<User?> get authStateChanges {
    return remoteDataSource.authStateChanges.map((userResponse) => userResponse?.toEntity());
  }

  @override
  Future<Either<AppException, Unit>> updateProfile({String? displayName, String? photoUrl}) async {
    try {
      await remoteDataSource.updateProfile(
        displayName: displayName,
        photoUrl: photoUrl,
      );

      // Update local user data if available
      final currentUser = await localDataSource.getCurrentUser();
      if (currentUser != null) {
        final updatedUser = currentUser.copyWith(
          displayName: displayName ?? currentUser.displayName,
          photoUrl: photoUrl ?? currentUser.photoUrl,
        );
        await localDataSource.saveUser(updatedUser);
      }

      return const Right(unit);
    } catch (e) {
      return Left(AuthException(
        message: 'Failed to update profile: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<AppException, Unit>> deleteAccount() async {
    try {
      await remoteDataSource.deleteAccount();
      await localDataSource.deleteUser();
      return const Right(unit);
    } catch (e) {
      return Left(AuthException(
        message: 'Failed to delete account: ${e.toString()}',
      ));
    }
  }
}
