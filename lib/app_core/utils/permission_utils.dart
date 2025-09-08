import 'package:permission_handler/permission_handler.dart';

class PermissionUtils {
  static Future<bool> requestMicrophonePermission() async {
    final status = await Permission.microphone.request();
    return status == PermissionStatus.granted;
  }

  static Future<bool> checkMicrophonePermission() async {
    final status = await Permission.microphone.status;
    return status == PermissionStatus.granted;
  }

  static Future<bool> requestStoragePermission() async {
    final status = await Permission.storage.request();
    return status == PermissionStatus.granted;
  }

  static Future<bool> checkStoragePermission() async {
    final status = await Permission.storage.status;
    return status == PermissionStatus.granted;
  }

  static Future<bool> requestNotificationPermission() async {
    final status = await Permission.notification.request();
    return status == PermissionStatus.granted;
  }

  static Future<Map<Permission, PermissionStatus>> requestAllPermissions() async {
    return await [
      Permission.microphone,
      Permission.storage,
      Permission.notification,
    ].request();
  }

  static Future<bool> openAppSettings() async {
    return await openAppSettings();
  }
}