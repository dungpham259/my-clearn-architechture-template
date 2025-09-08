import 'package:get_it/get_it.dart';
import 'package:just_audio/just_audio.dart';
import 'package:record/record.dart';
import 'package:voice_memory/data/data_sources/local/hive_local_data_source.dart';
import 'package:voice_memory/data/data_sources/local/local_data_source.dart';
import 'package:voice_memory/data/data_sources/network/firebase_data_source.dart';
import 'package:voice_memory/data/repositories/audio_repository_impl.dart';
import 'package:voice_memory/data/repositories/auth_repository_impl.dart';
import 'package:voice_memory/data/repositories/cloud_repository_impl.dart';
import 'package:voice_memory/domain/repositories/audio_repository.dart';
import 'package:voice_memory/domain/repositories/auth_repository.dart';
import 'package:voice_memory/domain/repositories/cloud_repository.dart';
import 'package:voice_memory/domain/use_cases/audio/get_recordings_use_case.dart';
import 'package:voice_memory/domain/use_cases/audio/start_recording_use_case.dart';
import 'package:voice_memory/domain/use_cases/audio/stop_recording_use_case.dart';
import 'package:voice_memory/domain/use_cases/audio/play_recording_use_case.dart';
import 'package:voice_memory/domain/use_cases/audio/pause_playback_use_case.dart';
import 'package:voice_memory/domain/use_cases/audio/stop_playback_use_case.dart';
import 'package:voice_memory/domain/use_cases/audio/seek_to_use_case.dart';
import 'package:voice_memory/domain/use_cases/audio/delete_recording_use_case.dart';
import 'package:voice_memory/domain/use_cases/auth/sign_in_with_email_use_case.dart';
import 'package:voice_memory/domain/use_cases/auth/sign_in_with_google_use_case.dart';
import 'package:voice_memory/domain/use_cases/cloud/upload_recording_use_case.dart';
import 'package:voice_memory/domain/use_cases/cloud/sync_recordings_use_case.dart';
import 'package:voice_memory/domain/use_cases/cloud/delete_from_cloud_use_case.dart';
import 'package:voice_memory/domain/use_cases/audio/get_playback_position_use_case.dart';
import 'package:voice_memory/domain/use_cases/audio/get_playback_state_use_case.dart';
import 'package:voice_memory/presentation/globals/global_states/auth/auth_bloc.dart';
import 'package:voice_memory/presentation/globals/global_states/system/system_bloc.dart';
import 'package:voice_memory/presentation/pages/home/bloc/home_bloc.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureDependencies() async {
  // External
  getIt.registerLazySingleton<AudioRecorder>(() => AudioRecorder());
  getIt.registerLazySingleton<AudioPlayer>(() => AudioPlayer());
  
  // Data Sources
  final localDataSource = HiveLocalDataSource();
  await localDataSource.init();
  getIt.registerLazySingleton<LocalDataSource>(() => localDataSource);
  
  getIt.registerLazySingleton<FirebaseDataSource>(() => FirebaseDataSourceImpl());
  
  // Repositories
  getIt.registerLazySingleton<AudioRepository>(
    () => AudioRepositoryImpl(
      localDataSource: getIt<LocalDataSource>(),
      audioRecorder: getIt<AudioRecorder>(),
      audioPlayer: getIt<AudioPlayer>(),
    ),
  );
  
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: getIt<FirebaseDataSource>(),
      localDataSource: getIt<LocalDataSource>(),
    ),
  );
  
  getIt.registerLazySingleton<CloudRepository>(
    () => CloudRepositoryImpl(
      firebaseDataSource: getIt<FirebaseDataSource>(),
      localDataSource: getIt<LocalDataSource>(),
    ),
  );
  
  // Use Cases - Audio
  getIt.registerLazySingleton(() => GetRecordingsUseCase(getIt<AudioRepository>()));
  getIt.registerLazySingleton(() => StartRecordingUseCase(getIt<AudioRepository>()));
  getIt.registerLazySingleton(() => StopRecordingUseCase(getIt<AudioRepository>()));
  getIt.registerLazySingleton(() => PlayRecordingUseCase(getIt<AudioRepository>()));
  getIt.registerLazySingleton(() => PausePlaybackUseCase(getIt<AudioRepository>()));
  getIt.registerLazySingleton(() => StopPlaybackUseCase(getIt<AudioRepository>()));
  getIt.registerLazySingleton(() => SeekToUseCase(getIt<AudioRepository>()));
  getIt.registerLazySingleton(() => DeleteRecordingUseCase(getIt<AudioRepository>()));
  
  // Use Cases - Auth
  getIt.registerLazySingleton(() => SignInWithEmailUseCase(getIt<AuthRepository>()));
  getIt.registerLazySingleton(() => SignInWithGoogleUseCase(getIt<AuthRepository>()));
  
  // Use Cases - Cloud
  getIt.registerLazySingleton(() => UploadRecordingUseCase(getIt<CloudRepository>()));
  getIt.registerLazySingleton(() => SyncRecordingsUseCase(getIt<CloudRepository>()));
  getIt.registerLazySingleton(() => DeleteFromCloudUseCase(getIt<CloudRepository>()));
  
  // Use Cases - Playback Streams
  getIt.registerLazySingleton(() => GetPlaybackPositionUseCase(getIt<AudioRepository>()));
  getIt.registerLazySingleton(() => GetPlaybackStateUseCase(getIt<AudioRepository>()));
  
  // Global BLoCs
  getIt.registerLazySingleton<SystemBloc>(
    () => SystemBloc(),
  );
  
  getIt.registerLazySingleton<AuthBloc>(
    () => AuthBloc(authRepository: getIt<AuthRepository>()),
  );
  
  // Page BLoCs
  getIt.registerFactory(
    () => HomeBloc(
      getRecordingsUseCase: getIt<GetRecordingsUseCase>(),
      startRecordingUseCase: getIt<StartRecordingUseCase>(),
      stopRecordingUseCase: getIt<StopRecordingUseCase>(),
      playRecordingUseCase: getIt<PlayRecordingUseCase>(),
      pausePlaybackUseCase: getIt<PausePlaybackUseCase>(),
      stopPlaybackUseCase: getIt<StopPlaybackUseCase>(),
      seekToUseCase: getIt<SeekToUseCase>(),
      deleteRecordingUseCase: getIt<DeleteRecordingUseCase>(),
      uploadRecordingUseCase: getIt<UploadRecordingUseCase>(),
      syncRecordingsUseCase: getIt<SyncRecordingsUseCase>(),
      deleteFromCloudUseCase: getIt<DeleteFromCloudUseCase>(),
      getPlaybackPositionUseCase: getIt<GetPlaybackPositionUseCase>(),
      getPlaybackStateUseCase: getIt<GetPlaybackStateUseCase>(),
    ),
  );
}