import 'package:injectable/injectable.dart';
import 'package:voice_memory/app_core/use_case/use_case.dart';
import 'package:voice_memory/domain/repositories/audio_repository.dart';

@lazySingleton
class PlayRecordingUseCase implements UseCase<void, String> {
  final AudioRepository repository;

  PlayRecordingUseCase(this.repository);

  @override
  Future<void> call(String recordingId) async {
    final result = await repository.playRecording(recordingId);
    result.fold(
      (failure) => throw failure,
      (success) => success,
    );
  }
}