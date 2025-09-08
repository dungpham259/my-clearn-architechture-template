import 'package:dartz/dartz.dart';
import 'package:voice_memory/app_core/exception/app_exception.dart';
import 'package:voice_memory/domain/entities/audio_recording.dart';

abstract class CloudRepository {
  Future<Either<AppException, String>> uploadRecording(AudioRecording recording);
  
  Future<Either<AppException, Unit>> downloadRecording(String recordingId);
  
  Future<Either<AppException, Unit>> deleteFromCloud(String recordingId);
  
  Future<Either<AppException, List<AudioRecording>>> syncRecordings();
  
  Future<Either<AppException, Unit>> enableAutoSync(bool enabled);
  
  Stream<double> getUploadProgress(String recordingId);
  
  Stream<double> getDownloadProgress(String recordingId);
}