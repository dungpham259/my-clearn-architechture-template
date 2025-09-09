import 'package:injectable/injectable.dart';
import 'package:voice_memory/app_core/use_case/use_case.dart';
import 'package:voice_memory/domain/entities/audio_recording.dart';
import 'package:voice_memory/domain/repositories/audio_repository.dart';

class StopRecordingParams {
  final String recordingId;

  StopRecordingParams({required this.recordingId});
}

@lazySingleton
class StopRecordingUseCase implements UseCase<AudioRecording, StopRecordingParams> {
  final AudioRepository repository;

  StopRecordingUseCase(this.repository);

  @override
  Future<AudioRecording> call(StopRecordingParams params) async {
    final result = await repository.stopRecording(params.recordingId);
    return result.fold(
      (failure) => throw failure,
      (recording) => recording,
    );
  }
}