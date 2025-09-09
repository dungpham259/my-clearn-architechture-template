import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:voice_memory/app_core/constants/app_constants.dart';
import 'package:voice_memory/data/data_sources/local/local_data_source.dart';
import 'package:voice_memory/domain/entities/audio_recording.dart';
import 'package:voice_memory/domain/entities/tag.dart';
import 'package:voice_memory/domain/entities/user.dart';

class HiveLocalDataSource implements LocalDataSource {
  late Box<Map> _recordingsBox;
  late Box<Map> _tagsBox;
  late Box<Map> _userBox;
  late Box<dynamic> _settingsBox;

  Future<void> init() async {
    await Hive.initFlutter();

    _recordingsBox = await Hive.openBox<Map>(AppConstants.recordingsBoxName);
    _tagsBox = await Hive.openBox<Map>(AppConstants.tagsBoxName);
    _userBox = await Hive.openBox<Map>(AppConstants.userBoxName);
    _settingsBox = await Hive.openBox('settings');
  }

  @override
  Future<List<AudioRecording>> getAllRecordings() async {
    try {
      final recordings = _recordingsBox.values
          .map((json) => AudioRecording.fromJson(Map<String, dynamic>.from(json)))
          .toList();

      // Sort by creation date (newest first)
      recordings.sort((a, b) => b.createdAt.compareTo(a.createdAt));

      return recordings;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<AudioRecording?> getRecordingById(String id) async {
    try {
      final json = _recordingsBox.get(id);
      if (json != null) {
        return AudioRecording.fromJson(Map<String, dynamic>.from(json));
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> saveRecording(AudioRecording recording) async {
    await _recordingsBox.put(recording.id, recording.toJson());
  }

  @override
  Future<void> deleteRecording(String id) async {
    await _recordingsBox.delete(id);
  }

  @override
  Future<void> updateRecording(AudioRecording recording) async {
    await _recordingsBox.put(recording.id, recording.toJson());
  }

  @override
  Future<List<AudioRecording>> searchRecordings(String query) async {
    try {
      final allRecordings = await getAllRecordings();
      final lowercaseQuery = query.toLowerCase();

      return allRecordings.where((recording) {
        return recording.title.toLowerCase().contains(lowercaseQuery) ||
            (recording.description?.toLowerCase().contains(lowercaseQuery) ?? false) ||
            recording.tags.any((tag) => tag.toLowerCase().contains(lowercaseQuery));
      }).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<List<AudioRecording>> getRecordingsByTags(List<String> tags) async {
    try {
      final allRecordings = await getAllRecordings();

      return allRecordings.where((recording) {
        return tags.any((tag) => recording.tags.contains(tag));
      }).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<List<Tag>> getAllTags() async {
    try {
      final tags =
          _tagsBox.values.map((json) => Tag.fromJson(Map<String, dynamic>.from(json))).toList();

      // Sort by usage count (most used first)
      tags.sort((a, b) => b.usageCount.compareTo(a.usageCount));

      return tags;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<Tag?> getTagById(String id) async {
    try {
      final json = _tagsBox.get(id);
      if (json != null) {
        return Tag.fromJson(Map<String, dynamic>.from(json));
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> saveTag(Tag tag) async {
    await _tagsBox.put(tag.id, tag.toJson());
  }

  @override
  Future<void> deleteTag(String id) async {
    await _tagsBox.delete(id);
  }

  @override
  Future<void> updateTag(Tag tag) async {
    await _tagsBox.put(tag.id, tag.toJson());
  }

  @override
  Future<List<Tag>> searchTags(String query) async {
    try {
      final allTags = await getAllTags();
      final lowercaseQuery = query.toLowerCase();

      return allTags.where((tag) {
        return tag.name.toLowerCase().contains(lowercaseQuery) ||
            (tag.description?.toLowerCase().contains(lowercaseQuery) ?? false);
      }).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<User?> getCurrentUser() async {
    try {
      final json = _userBox.get('current_user');
      if (json != null) {
        return User.fromJson(Map<String, dynamic>.from(json));
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> saveUser(User user) async {
    await _userBox.put('current_user', user.toJson());
  }

  @override
  Future<void> deleteUser() async {
    await _userBox.delete('current_user');
  }

  @override
  Future<bool> getAutoSyncEnabled() async {
    return _settingsBox.get('auto_sync_enabled', defaultValue: false);
  }

  @override
  Future<void> setAutoSyncEnabled(bool enabled) async {
    await _settingsBox.put('auto_sync_enabled', enabled);
  }

  @override
  Future<String?> getLastSyncTime() async {
    return _settingsBox.get('last_sync_time');
  }

  @override
  Future<void> setLastSyncTime(String time) async {
    await _settingsBox.put('last_sync_time', time);
  }
}
