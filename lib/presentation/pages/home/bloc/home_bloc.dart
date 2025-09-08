import 'dart:async';

import 'package:voice_memory/app_core/bases/base_cubit.dart';
import 'package:voice_memory/app_core/use_case/use_case.dart';
import 'package:voice_memory/domain/entities/audio_recording.dart';
import 'package:voice_memory/domain/use_cases/audio/delete_recording_use_case.dart';
import 'package:voice_memory/domain/use_cases/audio/get_playback_position_use_case.dart';
import 'package:voice_memory/domain/use_cases/audio/get_playback_state_use_case.dart';
import 'package:voice_memory/domain/use_cases/audio/get_recordings_use_case.dart';
import 'package:voice_memory/domain/use_cases/audio/pause_playback_use_case.dart';
import 'package:voice_memory/domain/use_cases/audio/play_recording_use_case.dart';
import 'package:voice_memory/domain/use_cases/audio/seek_to_use_case.dart';
import 'package:voice_memory/domain/use_cases/audio/start_recording_use_case.dart';
import 'package:voice_memory/domain/use_cases/audio/stop_playback_use_case.dart';
import 'package:voice_memory/domain/use_cases/audio/stop_recording_use_case.dart';
import 'package:voice_memory/domain/use_cases/cloud/delete_from_cloud_use_case.dart';
import 'package:voice_memory/domain/use_cases/cloud/sync_recordings_use_case.dart';
import 'package:voice_memory/domain/use_cases/cloud/upload_recording_use_case.dart';
import 'package:voice_memory/presentation/pages/home/bloc/home_event.dart';
import 'package:voice_memory/presentation/pages/home/bloc/home_state.dart';

class HomeBloc extends BaseCubit<HomeState> {
  final GetRecordingsUseCase getRecordingsUseCase;
  final StartRecordingUseCase startRecordingUseCase;
  final StopRecordingUseCase stopRecordingUseCase;
  final PlayRecordingUseCase playRecordingUseCase;
  final PausePlaybackUseCase pausePlaybackUseCase;
  final StopPlaybackUseCase stopPlaybackUseCase;
  final SeekToUseCase seekToUseCase;
  final DeleteRecordingUseCase deleteRecordingUseCase;
  final UploadRecordingUseCase uploadRecordingUseCase;
  final SyncRecordingsUseCase syncRecordingsUseCase;
  final DeleteFromCloudUseCase deleteFromCloudUseCase;
  final GetPlaybackPositionUseCase getPlaybackPositionUseCase;
  final GetPlaybackStateUseCase getPlaybackStateUseCase;

  Timer? _recordingTimer;
  Duration _currentDuration = Duration.zero;
  String? _currentRecordingId;

  // Playback streams
  StreamSubscription<Duration>? _playbackPositionSubscription;
  StreamSubscription<bool>? _playingSubscription;

  HomeBloc({
    required this.getRecordingsUseCase,
    required this.startRecordingUseCase,
    required this.stopRecordingUseCase,
    required this.playRecordingUseCase,
    required this.pausePlaybackUseCase,
    required this.stopPlaybackUseCase,
    required this.seekToUseCase,
    required this.deleteRecordingUseCase,
    required this.uploadRecordingUseCase,
    required this.syncRecordingsUseCase,
    required this.deleteFromCloudUseCase,
    required this.getPlaybackPositionUseCase,
    required this.getPlaybackStateUseCase,
  }) : super(const HomeState.initial()) {
    _setupPlaybackListeners();
  }

  void add(HomeEvent event) {
    event.when(
      loadRecordings: _onLoadRecordings,
      startRecording: _onStartRecording,
      stopRecording: _onStopRecording,
      pauseRecording: _onPauseRecording,
      resumeRecording: _onResumeRecording,
      deleteRecording: _onDeleteRecording,
      searchRecordings: _onSearchRecordings,
      updateRecordingDuration: _onUpdateRecordingDuration,
      recordingSaved: _onRecordingSaved,
      playRecording: _onPlayRecording,
      pausePlayback: _onPausePlayback,
      stopPlayback: _onStopPlayback,
      seekTo: _onSeekTo,
      uploadRecording: _onUploadRecording,
      syncRecordings: _onSyncRecordings,
    );
  }

  Future<void> _onLoadRecordings() async {
    try {
      emit(const HomeState.loading());

      final recordings = await getRecordingsUseCase(NoParams());

      emit(HomeState.loaded(recordings: recordings));
    } catch (e) {
      emit(HomeState.error(message: e.toString()));
    }
  }

  Future<void> _onStartRecording() async {
    try {
      final recordingId = await startRecordingUseCase(NoParams());
      _currentRecordingId = recordingId;
      _currentDuration = Duration.zero;

      _startRecordingTimer();

      final currentState = state;
      if (currentState is HomeLoaded) {
        emit(currentState.copyWith(
          isRecording: true,
          currentRecordingId: recordingId,
          recordingDuration: Duration.zero,
        ));
      }
    } catch (e) {
      emit(HomeState.error(message: e.toString()));
    }
  }

  Future<void> _onStopRecording() async {
    try {
      if (_currentRecordingId == null) return;

      _stopRecordingTimer();

      final recording = await stopRecordingUseCase(
        StopRecordingParams(recordingId: _currentRecordingId!),
      );

      _currentRecordingId = null;
      _currentDuration = Duration.zero;

      final currentState = state;
      if (currentState is HomeLoaded) {
        final updatedRecordings = [recording, ...currentState.recordings];
        emit(currentState.copyWith(
          recordings: updatedRecordings,
          isRecording: false,
          currentRecordingId: null,
          recordingDuration: Duration.zero,
        ));
      }
    } catch (e) {
      emit(HomeState.error(message: e.toString()));
    }
  }

  void _onPauseRecording() {
    _stopRecordingTimer();
    // TODO: Implement pause logic in use case
  }

  void _onResumeRecording() {
    _startRecordingTimer();
    // TODO: Implement resume logic in use case
  }

  Future<void> _onDeleteRecording(String recordingId) async {
    try {
      // Stop playback if the recording being deleted is currently playing
      final currentState = state;
      if (currentState is HomeLoaded &&
          currentState.isPlaying &&
          currentState.playingRecordingId == recordingId) {
        await stopPlaybackUseCase(NoParams());
      }

      // Find the recording to check if it's synced to cloud
      AudioRecording? recordingToDelete;
      if (currentState is HomeLoaded) {
        recordingToDelete =
            currentState.recordings.where((recording) => recording.id == recordingId).firstOrNull;
      }

      // Delete from cloud if it exists there
      if (recordingToDelete?.cloudUrl != null) {
        await deleteFromCloudUseCase(recordingId);
      }

      // Delete the recording locally
      await deleteRecordingUseCase(recordingId);

      // Update the state by removing the recording from the list
      if (currentState is HomeLoaded) {
        final updatedRecordings =
            currentState.recordings.where((recording) => recording.id != recordingId).toList();

        emit(currentState.copyWith(
          recordings: updatedRecordings,
          isPlaying:
              currentState.playingRecordingId == recordingId ? false : currentState.isPlaying,
          playingRecordingId: currentState.playingRecordingId == recordingId
              ? null
              : currentState.playingRecordingId,
          playbackPosition: currentState.playingRecordingId == recordingId
              ? Duration.zero
              : currentState.playbackPosition,
        ));
      }
    } catch (e) {
      emit(HomeState.error(message: 'Failed to delete recording: ${e.toString()}'));
    }
  }

  void _onSearchRecordings(String query) {
    // TODO: Implement search recordings use case
  }

  void _onUpdateRecordingDuration(Duration duration) {
    final currentState = state;
    if (currentState is HomeLoaded && currentState.isRecording) {
      emit(currentState.copyWith(recordingDuration: duration));
    }
  }

  void _onRecordingSaved(AudioRecording recording) {
    final currentState = state;
    if (currentState is HomeLoaded) {
      final updatedRecordings = [recording, ...currentState.recordings];
      emit(currentState.copyWith(recordings: updatedRecordings));
    }
  }

  void _startRecordingTimer() {
    _recordingTimer?.cancel();
    _recordingTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _currentDuration = Duration(seconds: timer.tick);
      add(HomeEvent.updateRecordingDuration(_currentDuration));
    });
  }

  void _stopRecordingTimer() {
    _recordingTimer?.cancel();
    _recordingTimer = null;
  }

  void _setupPlaybackListeners() {
    _playbackPositionSubscription?.cancel();
    _playingSubscription?.cancel();

    _playbackPositionSubscription = getPlaybackPositionUseCase().listen((position) {
      final currentState = state;
      if (currentState is HomeLoaded) {
        emit(currentState.copyWith(playbackPosition: position));
      }
    });

    _playingSubscription = getPlaybackStateUseCase().listen((isPlaying) {
      final currentState = state;
      if (currentState is HomeLoaded && currentState.isPlaying != isPlaying) {
        emit(currentState.copyWith(isPlaying: isPlaying));
      }
    });
  }

  Future<void> _onPlayRecording(String recordingId) async {
    try {
      await playRecordingUseCase(recordingId);
      final currentState = state;
      if (currentState is HomeLoaded) {
        emit(currentState.copyWith(
          isPlaying: true,
          playingRecordingId: recordingId,
        ));
      }
    } catch (e) {
      emit(HomeState.error(message: e.toString()));
    }
  }

  Future<void> _onPausePlayback() async {
    try {
      await pausePlaybackUseCase(NoParams());
      final currentState = state;
      if (currentState is HomeLoaded) {
        emit(currentState.copyWith(isPlaying: false));
      }
    } catch (e) {
      emit(HomeState.error(message: e.toString()));
    }
  }

  Future<void> _onStopPlayback() async {
    try {
      await stopPlaybackUseCase(NoParams());
      final currentState = state;
      if (currentState is HomeLoaded) {
        emit(currentState.copyWith(
          isPlaying: false,
          playingRecordingId: null,
          playbackPosition: Duration.zero,
        ));
      }
    } catch (e) {
      emit(HomeState.error(message: e.toString()));
    }
  }

  Future<void> _onSeekTo(Duration position) async {
    try {
      await seekToUseCase(SeekToParams(position: position));
    } catch (e) {
      emit(HomeState.error(message: e.toString()));
    }
  }

  Future<void> _onUploadRecording(AudioRecording recording) async {
    await runBlocCatching(
      action: () async {
        showLoading();
        await Future.delayed(const Duration(milliseconds: 2000)); // Small delay for UI update
        final currentState = state;
        if (currentState is HomeLoaded) {
          emit(currentState.copyWith(uploadingRecordingId: recording.id));
        }

        final downloadUrl = await uploadRecordingUseCase(recording);
        final updatedRecording = recording.copyWith(cloudUrl: downloadUrl, isSynced: true);

        if (currentState is HomeLoaded) {
          final updatedRecordings = currentState.recordings.map((r) {
            return r.id == recording.id ? updatedRecording : r;
          }).toList();

          emit(currentState.copyWith(
            recordings: updatedRecordings,
            uploadingRecordingId: null,
          ));
        }
      },
      onError: (e, s) {
        final currentState = state;
        if (currentState is HomeLoaded) {
          emit(currentState.copyWith(uploadingRecordingId: null));
        }
      },
      onFinally: () => hideLoading(),
    );
  }

  Future<void> _onSyncRecordings() async {
    try {
      final currentState = state;
      if (currentState is HomeLoaded) {
        emit(currentState.copyWith(isSyncing: true));
      }

      final cloudRecordings = await syncRecordingsUseCase(NoParams());

      if (currentState is HomeLoaded) {
        // Merge cloud recordings with local recordings
        final localRecordingIds = currentState.recordings.map((r) => r.id).toSet();
        final newRecordings =
            cloudRecordings.where((r) => !localRecordingIds.contains(r.id)).toList();
        final allRecordings = [...currentState.recordings, ...newRecordings];

        emit(currentState.copyWith(
          recordings: allRecordings,
          isSyncing: false,
        ));
      }
    } catch (e) {
      final currentState = state;
      if (currentState is HomeLoaded) {
        emit(currentState.copyWith(isSyncing: false));
      }
      emit(HomeState.error(message: e.toString()));
    }
  }

  @override
  Future<void> close() {
    _stopRecordingTimer();
    _playbackPositionSubscription?.cancel();
    _playingSubscription?.cancel();
    return super.close();
  }
}
