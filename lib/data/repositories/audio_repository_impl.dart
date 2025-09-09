import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:just_audio/just_audio.dart';
import 'package:record/record.dart';
import 'package:uuid/uuid.dart';
import 'package:voice_memory/app_core/exception/app_exception.dart';
import 'package:voice_memory/app_core/utils/file_utils.dart';
import 'package:voice_memory/data/data_sources/local/local_data_source.dart';
import 'package:voice_memory/domain/entities/audio_recording.dart';
import 'package:voice_memory/domain/repositories/audio_repository.dart';

@LazySingleton(as: AudioRepository)
class AudioRepositoryImpl implements AudioRepository {
  final LocalDataSource localDataSource;
  final AudioRecorder audioRecorder;
  final AudioPlayer audioPlayer;
  final Uuid uuid;

  AudioRepositoryImpl({
    required this.localDataSource,
    AudioRecorder? audioRecorder,
    AudioPlayer? audioPlayer,
    Uuid? uuid,
  })  : audioRecorder = audioRecorder ?? AudioRecorder(),
        audioPlayer = audioPlayer ?? AudioPlayer(),
        uuid = uuid ?? const Uuid();

  @override
  Future<Either<AppException, List<AudioRecording>>> getRecordings() async {
    try {
      final recordings = await localDataSource.getAllRecordings();
      return Right(recordings);
    } catch (e) {
      return Left(CacheException(
        message: 'Failed to load recordings: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<AppException, AudioRecording>> getRecordingById(String id) async {
    try {
      final recording = await localDataSource.getRecordingById(id);
      if (recording == null) {
        return Left(CacheException(message: 'Recording not found'));
      }
      return Right(recording);
    } catch (e) {
      return Left(CacheException(
        message: 'Failed to load recording: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<AppException, AudioRecording>> saveRecording(AudioRecording recording) async {
    try {
      await localDataSource.saveRecording(recording);
      return Right(recording);
    } catch (e) {
      return Left(CacheException(
        message: 'Failed to save recording: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<AppException, Unit>> deleteRecording(String id) async {
    try {
      final recording = await localDataSource.getRecordingById(id);
      if (recording != null) {
        // Delete the audio file
        await FileUtils.deleteFile(recording.filePath);
        // Delete from local database
        await localDataSource.deleteRecording(id);
      }
      return const Right(unit);
    } catch (e) {
      return Left(CacheException(
        message: 'Failed to delete recording: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<AppException, Unit>> updateRecording(AudioRecording recording) async {
    try {
      await localDataSource.updateRecording(recording);
      return const Right(unit);
    } catch (e) {
      return Left(CacheException(
        message: 'Failed to update recording: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<AppException, List<AudioRecording>>> searchRecordings(String query) async {
    try {
      final recordings = await localDataSource.searchRecordings(query);
      return Right(recordings);
    } catch (e) {
      return Left(CacheException(
        message: 'Failed to search recordings: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<AppException, List<AudioRecording>>> getRecordingsByTags(List<String> tags) async {
    try {
      final recordings = await localDataSource.getRecordingsByTags(tags);
      return Right(recordings);
    } catch (e) {
      return Left(CacheException(
        message: 'Failed to load recordings by tags: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<AppException, String>> startRecording() async {
    try {
      final hasPermission = await audioRecorder.hasPermission();
      if (!hasPermission) {
        return Left(PermissionException(message: 'Microphone permission required'));
      }

      final recordingId = uuid.v4();
      final file = await FileUtils.createRecordingFile(fileName: '$recordingId.m4a');

      await audioRecorder.start(
        const RecordConfig(
          encoder: AudioEncoder.aacLc,
          bitRate: 128000,
          sampleRate: 44100,
        ),
        path: file.path,
      );

      return Right(recordingId);
    } catch (e) {
      return Left(AudioException(
        message: 'Failed to start recording: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<AppException, AudioRecording>> stopRecording(String recordingId) async {
    try {
      final path = await audioRecorder.stop();
      if (path == null) {
        return Left(AudioException(message: 'No active recording found'));
      }

      final file = File(path);
      final fileSize = await file.length();
      
      // For now, we'll set a placeholder duration
      // In a real implementation, you'd use an audio library to get actual duration
      const duration = Duration(seconds: 10);

      final recording = AudioRecording(
        id: recordingId,
        title: 'Recording ${DateTime.now().toString()}',
        filePath: path,
        createdAt: DateTime.now(),
        duration: duration,
        fileSize: fileSize,
      );

      await localDataSource.saveRecording(recording);
      return Right(recording);
    } catch (e) {
      return Left(AudioException(
        message: 'Failed to stop recording: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<AppException, Unit>> pauseRecording(String recordingId) async {
    try {
      await audioRecorder.pause();
      return const Right(unit);
    } catch (e) {
      return Left(AudioException(
        message: 'Failed to pause recording: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<AppException, Unit>> resumeRecording(String recordingId) async {
    try {
      await audioRecorder.resume();
      return const Right(unit);
    } catch (e) {
      return Left(AudioException(
        message: 'Failed to resume recording: ${e.toString()}',
      ));
    }
  }

  @override
  Stream<Duration> getRecordingProgress(String recordingId) {
    // This would need to be implemented based on the recording library
    // For now, return a mock stream
    return Stream.periodic(const Duration(seconds: 1), (count) => Duration(seconds: count));
  }

  @override
  Future<Either<AppException, Unit>> playRecording(String recordingId) async {
    try {
      final recording = await localDataSource.getRecordingById(recordingId);
      if (recording == null) {
        return Left(CacheException(message: 'Recording not found'));
      }
      
      final file = File(recording.filePath);
      if (!await file.exists()) {
        return Left(CacheException(message: 'Audio file not found'));
      }
      
      await audioPlayer.setFilePath(recording.filePath);
      await audioPlayer.play();
      return const Right(unit);
    } catch (e) {
      return Left(AudioException(
        message: 'Failed to play recording: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<AppException, Unit>> pausePlayback() async {
    try {
      await audioPlayer.pause();
      return const Right(unit);
    } catch (e) {
      return Left(AudioException(
        message: 'Failed to pause playback: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<AppException, Unit>> stopPlayback() async {
    try {
      await audioPlayer.stop();
      return const Right(unit);
    } catch (e) {
      return Left(AudioException(
        message: 'Failed to stop playback: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<AppException, Unit>> seekTo(Duration position) async {
    try {
      await audioPlayer.seek(position);
      return const Right(unit);
    } catch (e) {
      return Left(AudioException(
        message: 'Failed to seek: ${e.toString()}',
      ));
    }
  }

  @override
  Stream<Duration> getPlaybackPosition() {
    return audioPlayer.positionStream;
  }

  @override
  Stream<bool> isPlaying() {
    return audioPlayer.playerStateStream.map((state) => state.playing);
  }
}