import 'package:dartz/dartz.dart';
import 'package:voice_memory/app_core/exception/app_exception.dart';
import 'package:voice_memory/domain/entities/audio_recording.dart';

abstract class AudioRepository {
  Future<Either<AppException, List<AudioRecording>>> getRecordings();
  
  Future<Either<AppException, AudioRecording>> getRecordingById(String id);
  
  Future<Either<AppException, AudioRecording>> saveRecording(AudioRecording recording);
  
  Future<Either<AppException, Unit>> deleteRecording(String id);
  
  Future<Either<AppException, Unit>> updateRecording(AudioRecording recording);
  
  Future<Either<AppException, List<AudioRecording>>> searchRecordings(String query);
  
  Future<Either<AppException, List<AudioRecording>>> getRecordingsByTags(List<String> tags);
  
  Future<Either<AppException, String>> startRecording();
  
  Future<Either<AppException, AudioRecording>> stopRecording(String recordingId);
  
  Future<Either<AppException, Unit>> pauseRecording(String recordingId);
  
  Future<Either<AppException, Unit>> resumeRecording(String recordingId);
  
  Stream<Duration> getRecordingProgress(String recordingId);
  
  // Playback methods
  Future<Either<AppException, Unit>> playRecording(String recordingId);
  
  Future<Either<AppException, Unit>> pausePlayback();
  
  Future<Either<AppException, Unit>> stopPlayback();
  
  Future<Either<AppException, Unit>> seekTo(Duration position);
  
  Stream<Duration> getPlaybackPosition();
  
  Stream<bool> isPlaying();
}