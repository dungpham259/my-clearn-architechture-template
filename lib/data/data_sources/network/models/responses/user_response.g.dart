// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserResponse _$UserResponseFromJson(Map<String, dynamic> json) =>
    _UserResponse(
      id: json['id'] as String,
      email: json['email'] as String,
      displayName: json['display_name'] as String?,
      photoUrl: json['photo_url'] as String?,
      createdAt: json['created_at'] as String,
      lastLoginAt: json['last_login_at'] as String?,
      isPremium: json['is_premium'] as bool? ?? false,
      totalRecordings: (json['total_recordings'] as num?)?.toInt() ?? 0,
      totalStorageUsed: (json['total_storage_used'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$UserResponseToJson(_UserResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'display_name': instance.displayName,
      'photo_url': instance.photoUrl,
      'created_at': instance.createdAt,
      'last_login_at': instance.lastLoginAt,
      'is_premium': instance.isPremium,
      'total_recordings': instance.totalRecordings,
      'total_storage_used': instance.totalStorageUsed,
    };
