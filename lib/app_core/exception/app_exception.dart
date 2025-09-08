enum GlobalExceptionShowType { toast, dialogOneButton, none }

abstract class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic originalError;
  final GlobalExceptionShowType showType;
  final bool isGlobal;

  const AppException({
    required this.message,
    this.code,
    this.originalError,
    this.showType = GlobalExceptionShowType.toast,
    this.isGlobal = true,
  });

  factory AppException.from(Object error) {
    if (error is AppException) return error;
    return UnknownException(message: error.toString());
  }

  @override
  String toString() {
    return 'AppException: $message${code != null ? ' (Code: $code)' : ''}';
  }
}

class NetworkException extends AppException {
  const NetworkException({
    required super.message,
    super.code,
    super.originalError,
  });
}

class CacheException extends AppException {
  const CacheException({
    required super.message,
    super.code,
    super.originalError,
  });
}

class PermissionException extends AppException {
  const PermissionException({
    required super.message,
    super.code,
    super.originalError,
  });
}

class AudioException extends AppException {
  const AudioException({
    required super.message,
    super.code,
    super.originalError,
  });
}

class FileException extends AppException {
  const FileException({
    required super.message,
    super.code,
    super.originalError,
  });
}

class AuthException extends AppException {
  const AuthException({
    required super.message,
    super.code,
    super.originalError,
  });
}

class UnknownException extends AppException {
  const UnknownException({
    required super.message,
    super.code,
    super.originalError,
  });
}