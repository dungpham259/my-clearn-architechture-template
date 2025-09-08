import 'package:voice_memory/domain/entities/audio_recording.dart';
import 'package:voice_memory/domain/entities/tag.dart';
import 'package:voice_memory/domain/entities/user.dart';

abstract class LocalDataSource {
  // Audio Recordings
  Future<List<AudioRecording>> getAllRecordings();
  Future<AudioRecording?> getRecordingById(String id);
  Future<void> saveRecording(AudioRecording recording);
  Future<void> deleteRecording(String id);
  Future<void> updateRecording(AudioRecording recording);
  Future<List<AudioRecording>> searchRecordings(String query);
  Future<List<AudioRecording>> getRecordingsByTags(List<String> tags);

  // Tags
  Future<List<Tag>> getAllTags();
  Future<Tag?> getTagById(String id);
  Future<void> saveTag(Tag tag);
  Future<void> deleteTag(String id);
  Future<void> updateTag(Tag tag);
  Future<List<Tag>> searchTags(String query);

  // User
  Future<User?> getCurrentUser();
  Future<void> saveUser(User user);
  Future<void> deleteUser();

  // Settings
  Future<bool> getAutoSyncEnabled();
  Future<void> setAutoSyncEnabled(bool enabled);
  Future<String?> getLastSyncTime();
  Future<void> setLastSyncTime(String time);
}
