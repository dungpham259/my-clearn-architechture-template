// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audio_recording.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudioRecording _$AudioRecordingFromJson(Map<String, dynamic> json) =>
    _AudioRecording(
      id: json['id'] as String,
      title: json['title'] as String,
      filePath: json['filePath'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      duration: Duration(microseconds: (json['duration'] as num).toInt()),
      fileSize: (json['fileSize'] as num).toInt(),
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      description: json['description'] as String?,
      cloudUrl: json['cloudUrl'] as String?,
      isSynced: json['isSynced'] as bool? ?? false,
      isUploading: json['isUploading'] as bool? ?? false,
      lastPlayedAt: json['lastPlayedAt'] == null
          ? null
          : DateTime.parse(json['lastPlayedAt'] as String),
      playCount: (json['playCount'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$AudioRecordingToJson(_AudioRecording instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'filePath': instance.filePath,
      'createdAt': instance.createdAt.toIso8601String(),
      'duration': instance.duration.inMicroseconds,
      'fileSize': instance.fileSize,
      'tags': instance.tags,
      'description': instance.description,
      'cloudUrl': instance.cloudUrl,
      'isSynced': instance.isSynced,
      'isUploading': instance.isUploading,
      'lastPlayedAt': instance.lastPlayedAt?.toIso8601String(),
      'playCount': instance.playCount,
    };
