import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:voice_memory/domain/entities/audio_recording.dart';

part 'home_state.freezed.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState.initial() = HomeInitial;
  
  const factory HomeState.loading() = HomeLoading;
  
  const factory HomeState.loaded({
    required List<AudioRecording> recordings,
    @Default(false) bool isRecording,
    String? currentRecordingId,
    @Default(Duration.zero) Duration recordingDuration,
    // Playback state
    @Default(false) bool isPlaying,
    String? playingRecordingId,
    @Default(Duration.zero) Duration playbackPosition,
    @Default(Duration.zero) Duration playbackDuration,
    // Cloud sync state
    @Default(false) bool isSyncing,
    String? uploadingRecordingId,
  }) = HomeLoaded;
  
  const factory HomeState.error({
    required String message,
    String? code,
  }) = HomeError;
}