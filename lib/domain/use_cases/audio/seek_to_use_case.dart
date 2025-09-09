import 'package:injectable/injectable.dart';
import 'package:voice_memory/app_core/use_case/use_case.dart';
import 'package:voice_memory/domain/repositories/audio_repository.dart';

class SeekToParams {
  final Duration position;
  
  SeekToParams({required this.position});
}

@lazySingleton
class SeekToUseCase implements UseCase<void, SeekToParams> {
  final AudioRepository repository;

  SeekToUseCase(this.repository);

  @override
  Future<void> call(SeekToParams params) async {
    final result = await repository.seekTo(params.position);
    result.fold(
      (failure) => throw failure,
      (success) => success,
    );
  }
}