class AppConstants {
  // Audio Settings
  static const int maxRecordingDurationMinutes = 60;
  static const int defaultBitrate = 128000;
  static const int defaultSampleRate = 44100;
  
  // File Settings
  static const int maxFileSizeMB = 50;
  static const List<String> supportedAudioFormats = ['mp3', 'm4a', 'wav'];
  
  // Storage
  static const String audioDirectoryName = 'voice_memory_recordings';
  static const String metadataFileName = 'metadata.json';
  
  // Cloud Sync
  static const int maxRetryAttempts = 3;
  static const Duration syncTimeout = Duration(minutes: 5);
  
  // UI
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  static const double defaultBorderRadius = 12.0;
  static const double defaultPadding = 16.0;
  
  // Database
  static const String hiveBoxName = 'voice_memory_box';
  static const String recordingsBoxName = 'recordings';
  static const String tagsBoxName = 'tags';
  static const String userBoxName = 'user';
}