import 'package:injectable/injectable.dart';
import 'package:voice_memory/app_core/use_case/use_case.dart';
import 'package:voice_memory/domain/entities/audio_recording.dart';
import 'package:voice_memory/domain/repositories/audio_repository.dart';

@lazySingleton
class GetRecordingsUseCase implements UseCase<List<AudioRecording>, NoParams> {
  final AudioRepository repository;

  GetRecordingsUseCase(this.repository);

  @override
  Future<List<AudioRecording>> call(NoParams params) async {
    final result = await repository.getRecordings();
    return result.fold(
      (failure) => throw failure,
      (recordings) => recordings,
    );
  }
}