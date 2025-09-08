import 'package:voice_memory/domain/repositories/audio_repository.dart';

class GetPlaybackPositionUseCase {
  final AudioRepository repository;

  GetPlaybackPositionUseCase(this.repository);

  Stream<Duration> call() {
    return repository.getPlaybackPosition();
  }
}