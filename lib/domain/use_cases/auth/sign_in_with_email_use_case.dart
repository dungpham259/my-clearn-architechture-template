import 'package:injectable/injectable.dart';
import 'package:voice_memory/app_core/use_case/use_case.dart';
import 'package:voice_memory/domain/entities/user.dart';
import 'package:voice_memory/domain/repositories/auth_repository.dart';

class SignInWithEmailParams {
  final String email;
  final String password;

  SignInWithEmailParams({
    required this.email,
    required this.password,
  });
}

@lazySingleton
class SignInWithEmailUseCase implements UseCase<User, SignInWithEmailParams> {
  final AuthRepository repository;

  SignInWithEmailUseCase(this.repository);

  @override
  Future<User> call(SignInWithEmailParams params) async {
    final result = await repository.signInWithEmail(params.email, params.password);
    return result.fold(
      (failure) => throw failure,
      (user) => user,
    );
  }
}