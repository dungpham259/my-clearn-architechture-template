// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audio_recording_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioRecordingResponse _$AudioRecordingResponseFromJson(
        Map<String, dynamic> json) =>
    _AudioRecordingResponse(
      id: json['id'] as String,
      title: json['title'] as String,
      filePath: json['file_path'] as String,
      createdAt: json['created_at'] as String,
      durationMs: (json['duration_ms'] as num).toInt(),
      fileSize: (json['file_size'] as num).toInt(),
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      description: json['description'] as String?,
      cloudUrl: json['cloud_url'] as String?,
      isSynced: json['is_synced'] as bool? ?? false,
      isUploading: json['is_uploading'] as bool? ?? false,
      lastPlayedAt: json['last_played_at'] as String?,
      playCount: (json['play_count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$AudioRecordingResponseToJson(
        _AudioRecordingResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'file_path': instance.filePath,
      'created_at': instance.createdAt,
      'duration_ms': instance.durationMs,
      'file_size': instance.fileSize,
      'tags': instance.tags,
      'description': instance.description,
      'cloud_url': instance.cloudUrl,
      'is_synced': instance.isSynced,
      'is_uploading': instance.isUploading,
      'last_played_at': instance.lastPlayedAt,
      'play_count': instance.playCount,
    };
