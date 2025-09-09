import 'package:injectable/injectable.dart';
import 'package:voice_memory/app_core/use_case/use_case.dart';
import 'package:voice_memory/domain/entities/user.dart';
import 'package:voice_memory/domain/repositories/auth_repository.dart';

@lazySingleton
class SignInWithGoogleUseCase implements UseCase<User, NoParams> {
  final AuthRepository repository;

  SignInWithGoogleUseCase(this.repository);

  @override
  Future<User> call(NoParams params) async {
    final result = await repository.signInWithGoogle();
    return result.fold(
      (failure) => throw failure,
      (user) => user,
    );
  }
}