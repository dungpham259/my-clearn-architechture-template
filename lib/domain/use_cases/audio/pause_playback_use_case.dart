import 'package:injectable/injectable.dart';
import 'package:voice_memory/app_core/use_case/use_case.dart';
import 'package:voice_memory/domain/repositories/audio_repository.dart';

@lazySingleton
class PausePlaybackUseCase implements UseCase<void, NoParams> {
  final AudioRepository repository;

  PausePlaybackUseCase(this.repository);

  @override
  Future<void> call(NoParams params) async {
    final result = await repository.pausePlayback();
    result.fold(
      (failure) => throw failure,
      (success) => success,
    );
  }
}