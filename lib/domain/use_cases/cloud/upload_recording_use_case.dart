import 'package:injectable/injectable.dart';
import 'package:voice_memory/app_core/use_case/use_case.dart';
import 'package:voice_memory/domain/entities/audio_recording.dart';
import 'package:voice_memory/domain/repositories/cloud_repository.dart';

@lazySingleton
class UploadRecordingUseCase implements UseCase<String, AudioRecording> {
  final CloudRepository repository;

  UploadRecordingUseCase(this.repository);

  @override
  Future<String> call(AudioRecording recording) async {
    final result = await repository.uploadRecording(recording);
    return result.fold(
      (failure) => throw failure,
      (downloadUrl) => downloadUrl,
    );
  }
}