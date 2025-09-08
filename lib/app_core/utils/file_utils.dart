import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:voice_memory/app_core/constants/app_constants.dart';

class FileUtils {
  static Future<Directory> getAppDirectory() async {
    final appDir = await getApplicationDocumentsDirectory();
    final voiceMemoryDir = Directory('${appDir.path}/${AppConstants.audioDirectoryName}');
    
    if (!await voiceMemoryDir.exists()) {
      await voiceMemoryDir.create(recursive: true);
    }
    
    return voiceMemoryDir;
  }

  static Future<String> generateUniqueFileName({String extension = 'm4a'}) async {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    return 'recording_$timestamp.$extension';
  }

  static Future<File> createRecordingFile({String? fileName}) async {
    final directory = await getAppDirectory();
    final name = fileName ?? await generateUniqueFileName();
    return File('${directory.path}/$name');
  }

  static Future<bool> deleteFile(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  static Future<int> getFileSize(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        return await file.length();
      }
      return 0;
    } catch (e) {
      return 0;
    }
  }

  static String formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }

  static String getFileExtension(String filePath) {
    return filePath.split('.').last.toLowerCase();
  }

  static bool isAudioFile(String filePath) {
    final extension = getFileExtension(filePath);
    return AppConstants.supportedAudioFormats.contains(extension);
  }
}