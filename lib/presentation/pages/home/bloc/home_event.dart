import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:voice_memory/domain/entities/audio_recording.dart';

part 'home_event.freezed.dart';

@freezed
class HomeEvent with _$HomeEvent {
  const factory HomeEvent.loadRecordings() = LoadRecordings;
  
  const factory HomeEvent.startRecording() = StartRecording;
  
  const factory HomeEvent.stopRecording() = StopRecording;
  
  const factory HomeEvent.pauseRecording() = PauseRecording;
  
  const factory HomeEvent.resumeRecording() = ResumeRecording;
  
  const factory HomeEvent.deleteRecording(String recordingId) = DeleteRecording;
  
  const factory HomeEvent.searchRecordings(String query) = SearchRecordings;
  
  const factory HomeEvent.updateRecordingDuration(Duration duration) = UpdateRecordingDuration;
  
  const factory HomeEvent.recordingSaved(AudioRecording recording) = RecordingSaved;
  
  // Playback events
  const factory HomeEvent.playRecording(String recordingId) = PlayRecordingEvent;
  
  const factory HomeEvent.pausePlayback() = PausePlaybackEvent;
  
  const factory HomeEvent.stopPlayback() = StopPlaybackEvent;
  
  const factory HomeEvent.seekTo(Duration position) = SeekToEvent;
  
  // Cloud events  
  const factory HomeEvent.uploadRecording(AudioRecording recording) = UploadRecordingEvent;
  
  const factory HomeEvent.syncRecordings() = SyncRecordingsEvent;
}