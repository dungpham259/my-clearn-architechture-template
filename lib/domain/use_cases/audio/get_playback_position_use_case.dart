import 'package:injectable/injectable.dart';
import 'package:voice_memory/domain/repositories/audio_repository.dart';

@lazySingleton
class GetPlaybackPositionUseCase {
  final AudioRepository repository;

  GetPlaybackPositionUseCase(this.repository);

  Stream<Duration> call() {
    return repository.getPlaybackPosition();
  }
}