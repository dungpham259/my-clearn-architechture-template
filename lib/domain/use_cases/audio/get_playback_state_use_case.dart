import 'package:voice_memory/domain/repositories/audio_repository.dart';

class GetPlaybackStateUseCase {
  final AudioRepository repository;

  GetPlaybackStateUseCase(this.repository);

  Stream<bool> call() {
    return repository.isPlaying();
  }
}