import 'package:injectable/injectable.dart';
import 'package:voice_memory/app_core/use_case/use_case.dart';
import 'package:voice_memory/domain/entities/audio_recording.dart';
import 'package:voice_memory/domain/repositories/cloud_repository.dart';

@lazySingleton
class SyncRecordingsUseCase implements UseCase<List<AudioRecording>, NoParams> {
  final CloudRepository repository;

  SyncRecordingsUseCase(this.repository);

  @override
  Future<List<AudioRecording>> call(NoParams params) async {
    final result = await repository.syncRecordings();
    return result.fold(
      (failure) => throw failure,
      (recordings) => recordings,
    );
  }
}