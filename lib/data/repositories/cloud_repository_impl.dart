import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:voice_memory/app_core/exception/app_exception.dart';
import 'package:voice_memory/data/data_sources/local/local_data_source.dart';
import 'package:voice_memory/data/data_sources/network/firebase_data_source.dart';
import 'package:voice_memory/data/data_sources/network/models/responses/audio_recording_response.dart';
import 'package:voice_memory/domain/entities/audio_recording.dart';
import 'package:voice_memory/domain/repositories/cloud_repository.dart';

@LazySingleton(as: CloudRepository)
class CloudRepositoryImpl implements CloudRepository {
  final FirebaseDataSource firebaseDataSource;
  final LocalDataSource localDataSource;
  final FirebaseFirestore firestore;

  CloudRepositoryImpl({
    required this.firebaseDataSource,
    required this.localDataSource,
    FirebaseFirestore? firestore,
  }) : firestore = firestore ?? FirebaseFirestore.instance;

  @override
  Future<Either<AppException, String>> uploadRecording(AudioRecording recording) async {
    try {
      print("Attempting to upload recording: ${recording.id}");
      print("File path from recording: ${recording.filePath}");

      final file = File(recording.filePath);
      final fileExists = await file.exists();
      print("File exists at path: $fileExists");

      if (!fileExists) {
        print("File does not exist, returning error");
        return Left(CacheException(message: 'Audio file not found at path: ${recording.filePath}'));
      }

      final fileSize = await file.length();
      print("File size: $fileSize bytes");

      // Upload audio file to Firebase Storage
      print("Starting Firebase Storage upload...");
      final downloadUrl = await firebaseDataSource.uploadRecording(recording.id, file);

      // Save recording metadata to Firestore
      final recordingData = AudioRecordingResponseMapper.fromEntity(recording).toJson();
      recordingData['cloudUrl'] = downloadUrl;
      recordingData['isUploaded'] = true;

      await firestore.collection('recordings').doc(recording.id).set(recordingData);

      // Update local record with cloud URL
      final updatedRecording = recording.copyWith(cloudUrl: downloadUrl);
      await localDataSource.updateRecording(updatedRecording);

      return Right(downloadUrl);
    } catch (e) {
      return Left(NetworkException(
        message: 'Failed to upload recording: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<AppException, Unit>> downloadRecording(String recordingId) async {
    try {
      // Get recording metadata from Firestore
      final doc = await firestore.collection('recordings').doc(recordingId).get();

      if (!doc.exists) {
        return Left(NetworkException(message: 'Recording not found in cloud'));
      }

      final recordingData = doc.data()!;
      final cloudUrl = recordingData['cloudUrl'] as String?;

      if (cloudUrl == null) {
        return Left(NetworkException(message: 'Cloud URL not found'));
      }

      // Check if already exists locally
      final existingRecording = await localDataSource.getRecordingById(recordingId);
      if (existingRecording != null) {
        final file = File(existingRecording.filePath);
        if (await file.exists()) {
          return const Right(unit); // Already downloaded
        }
      }

      // Create local file path
      final fileName = '$recordingId.m4a';
      final localFile =
          await File('${Directory.systemTemp.path}/recordings/$fileName').create(recursive: true);

      // Download file from Firebase Storage
      await firebaseDataSource.downloadRecording(cloudUrl, localFile.path);

      // Save recording metadata locally
      final recording = AudioRecordingResponse.fromJson(recordingData).toEntity().copyWith(
            filePath: localFile.path,
          );
      await localDataSource.saveRecording(recording);

      return const Right(unit);
    } catch (e) {
      return Left(NetworkException(
        message: 'Failed to download recording: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<AppException, Unit>> deleteFromCloud(String recordingId) async {
    try {
      // Get recording metadata from Firestore
      final doc = await firestore.collection('recordings').doc(recordingId).get();

      if (doc.exists) {
        final recordingData = doc.data()!;
        final cloudUrl = recordingData['cloudUrl'] as String?;

        // Delete file from Firebase Storage
        if (cloudUrl != null) {
          await firebaseDataSource.deleteFromStorage(cloudUrl);
        }

        // Delete metadata from Firestore
        await firestore.collection('recordings').doc(recordingId).delete();
      }

      return const Right(unit);
    } catch (e) {
      return Left(NetworkException(
        message: 'Failed to delete from cloud: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<AppException, List<AudioRecording>>> syncRecordings() async {
    try {
      final currentUser = await firebaseDataSource.getCurrentUser();
      if (currentUser == null) {
        return Left(AuthException(message: 'User not authenticated'));
      }

      // Get all recordings from Firestore
      final querySnapshot =
          await firestore.collection('recordings').where('userId', isEqualTo: currentUser.id).get();

      final cloudRecordings = <AudioRecording>[];

      for (final doc in querySnapshot.docs) {
        try {
          final recordingResponse = AudioRecordingResponse.fromJson(doc.data());
          final recording = recordingResponse.toEntity();
          cloudRecordings.add(recording);

          // Check if exists locally, if not download
          final localRecording = await localDataSource.getRecordingById(recording.id);
          if (localRecording == null) {
            await downloadRecording(recording.id);
          }
        } catch (e) {
          // Skip malformed records
          continue;
        }
      }

      return Right(cloudRecordings);
    } catch (e) {
      return Left(NetworkException(
        message: 'Failed to sync recordings: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<AppException, Unit>> enableAutoSync(bool enabled) async {
    try {
      final currentUser = await firebaseDataSource.getCurrentUser();
      if (currentUser == null) {
        return Left(AuthException(message: 'User not authenticated'));
      }

      await firestore.collection('users').doc(currentUser.id).set({
        'autoSyncEnabled': enabled,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      return const Right(unit);
    } catch (e) {
      return Left(NetworkException(
        message: 'Failed to update auto sync setting: ${e.toString()}',
      ));
    }
  }

  @override
  Stream<double> getUploadProgress(String recordingId) {
    return firebaseDataSource.getUploadProgress(recordingId);
  }

  @override
  Stream<double> getDownloadProgress(String recordingId) {
    return firebaseDataSource.getDownloadProgress(recordingId);
  }
}
