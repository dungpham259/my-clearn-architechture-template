import 'package:voice_memory/app_core/use_case/use_case.dart';
import 'package:voice_memory/domain/repositories/audio_repository.dart';

class StartRecordingUseCase implements UseCase<String, NoParams> {
  final AudioRepository repository;

  StartRecordingUseCase(this.repository);

  @override
  Future<String> call(NoParams params) async {
    final result = await repository.startRecording();
    return result.fold(
      (failure) => throw failure,
      (recordingId) => recordingId,
    );
  }
}