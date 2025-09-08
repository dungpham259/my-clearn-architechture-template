import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:voice_memory/domain/entities/user.dart';

part 'user_response.freezed.dart';
part 'user_response.g.dart';

@freezed
abstract class UserResponse with _$UserResponse {
  const factory UserResponse({
    @JsonKey(name: 'id') required String id,
    @JsonKey(name: 'email') required String email,
    @JsonKey(name: 'display_name') String? displayName,
    @JsonKey(name: 'photo_url') String? photoUrl,
    @JsonKey(name: 'created_at') required String createdAt,
    @JsonKey(name: 'last_login_at') String? lastLoginAt,
    @JsonKey(name: 'is_premium') @Default(false) bool isPremium,
    @JsonKey(name: 'total_recordings') @Default(0) int totalRecordings,
    @JsonKey(name: 'total_storage_used') @Default(0) int totalStorageUsed,
  }) = _UserResponse;

  factory UserResponse.fromJson(Map<String, dynamic> json) => _$UserResponseFromJson(json);
}

extension UserResponseMapper on UserResponse {
  User toEntity() {
    return User(
      id: id,
      email: email,
      displayName: displayName,
      photoUrl: photoUrl,
      createdAt: DateTime.parse(createdAt),
      lastLoginAt: lastLoginAt != null ? DateTime.parse(lastLoginAt!) : null,
      isPremium: isPremium,
      totalRecordings: totalRecordings,
      totalStorageUsed: totalStorageUsed,
    );
  }
}
