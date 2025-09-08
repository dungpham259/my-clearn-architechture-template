import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:voice_memory/domain/entities/audio_recording.dart';

part 'audio_recording_response.freezed.dart';
part 'audio_recording_response.g.dart';

@freezed
abstract class AudioRecordingResponse with _$AudioRecordingResponse {
  const factory AudioRecordingResponse({
    @JsonKey(name: 'id') required String id,
    @JsonKey(name: 'title') required String title,
    @JsonKey(name: 'file_path') required String filePath,
    @JsonKey(name: 'created_at') required String createdAt,
    @JsonKey(name: 'duration_ms') required int durationMs,
    @JsonKey(name: 'file_size') required int fileSize,
    @JsonKey(name: 'tags') @Default([]) List<String> tags,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'cloud_url') String? cloudUrl,
    @JsonKey(name: 'is_synced') @Default(false) bool isSynced,
    @JsonKey(name: 'is_uploading') @Default(false) bool isUploading,
    @JsonKey(name: 'last_played_at') String? lastPlayedAt,
    @JsonKey(name: 'play_count') @Default(0) int playCount,
  }) = _AudioRecordingResponse;

  factory AudioRecordingResponse.fromJson(Map<String, dynamic> json) =>
      _$AudioRecordingResponseFromJson(json);
}

extension AudioRecordingResponseMapper on AudioRecordingResponse {
  AudioRecording toEntity() {
    return AudioRecording(
      id: id,
      title: title,
      filePath: filePath,
      createdAt: DateTime.parse(createdAt),
      duration: Duration(milliseconds: durationMs),
      fileSize: fileSize,
      tags: tags,
      description: description,
      cloudUrl: cloudUrl,
      isSynced: isSynced,
      isUploading: isUploading,
      lastPlayedAt: lastPlayedAt != null ? DateTime.parse(lastPlayedAt!) : null,
      playCount: playCount,
    );
  }

  static AudioRecordingResponse fromEntity(AudioRecording entity) {
    return AudioRecordingResponse(
      id: entity.id,
      title: entity.title,
      filePath: entity.filePath,
      createdAt: entity.createdAt.toIso8601String(),
      durationMs: entity.duration.inMilliseconds,
      fileSize: entity.fileSize,
      tags: entity.tags,
      description: entity.description,
      cloudUrl: entity.cloudUrl,
      isSynced: entity.isSynced,
      isUploading: entity.isUploading,
      lastPlayedAt: entity.lastPlayedAt?.toIso8601String(),
      playCount: entity.playCount,
    );
  }
}
