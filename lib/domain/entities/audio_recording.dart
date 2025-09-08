import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:voice_memory/data/data_sources/network/models/responses/audio_recording_response.dart';

part 'audio_recording.freezed.dart';
part 'audio_recording.g.dart';

@freezed
abstract class AudioRecording with _$AudioRecording {
  const factory AudioRecording({
    required String id,
    required String title,
    required String filePath,
    required DateTime createdAt,
    required Duration duration,
    required int fileSize,
    @Default([]) List<String> tags,
    String? description,
    String? cloudUrl,
    @Default(false) bool isSynced,
    @Default(false) bool isUploading,
    DateTime? lastPlayedAt,
    @Default(0) int playCount,
  }) = _AudioRecording;

  factory AudioRecording.fromJson(Map<String, dynamic> json) => _$AudioRecordingFromJson(json);
}

extension AudioRecordingEntityMapper on AudioRecording {
  AudioRecordingResponse toResponse() {
    return AudioRecordingResponse(
      id: id,
      title: title,
      filePath: filePath,
      createdAt: createdAt.toIso8601String(),
      durationMs: duration.inMilliseconds,
      fileSize: fileSize,
      tags: tags,
      description: description,
      cloudUrl: cloudUrl,
      isSynced: isSynced,
      isUploading: isUploading,
      lastPlayedAt: lastPlayedAt?.toIso8601String(),
      playCount: playCount,
    );
  }

  Map<String, dynamic> toJson() {
    return toResponse().toJson();
  }
}
