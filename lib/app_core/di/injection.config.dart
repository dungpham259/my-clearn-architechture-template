// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:firebase_storage/firebase_storage.dart' as _i457;
import 'package:get_it/get_it.dart' as _i174;
import 'package:google_sign_in/google_sign_in.dart' as _i116;
import 'package:injectable/injectable.dart' as _i526;
import 'package:just_audio/just_audio.dart' as _i501;
import 'package:record/record.dart' as _i1039;
import 'package:uuid/uuid.dart' as _i706;
import 'package:voice_memory/app_core/di/app_module.dart' as _i499;
import 'package:voice_memory/data/data_sources/local/local_data_source.dart'
    as _i1020;
import 'package:voice_memory/data/data_sources/network/firebase_data_source.dart'
    as _i84;
import 'package:voice_memory/data/repositories/audio_repository_impl.dart'
    as _i101;
import 'package:voice_memory/data/repositories/auth_repository_impl.dart'
    as _i990;
import 'package:voice_memory/data/repositories/cloud_repository_impl.dart'
    as _i1004;
import 'package:voice_memory/domain/repositories/audio_repository.dart'
    as _i152;
import 'package:voice_memory/domain/repositories/auth_repository.dart' as _i461;
import 'package:voice_memory/domain/repositories/cloud_repository.dart'
    as _i452;
import 'package:voice_memory/domain/use_cases/audio/delete_recording_use_case.dart'
    as _i285;
import 'package:voice_memory/domain/use_cases/audio/get_playback_position_use_case.dart'
    as _i1003;
import 'package:voice_memory/domain/use_cases/audio/get_playback_state_use_case.dart'
    as _i252;
import 'package:voice_memory/domain/use_cases/audio/get_recordings_use_case.dart'
    as _i827;
import 'package:voice_memory/domain/use_cases/audio/pause_playback_use_case.dart'
    as _i886;
import 'package:voice_memory/domain/use_cases/audio/play_recording_use_case.dart'
    as _i392;
import 'package:voice_memory/domain/use_cases/audio/seek_to_use_case.dart'
    as _i345;
import 'package:voice_memory/domain/use_cases/audio/start_recording_use_case.dart'
    as _i770;
import 'package:voice_memory/domain/use_cases/audio/stop_playback_use_case.dart'
    as _i125;
import 'package:voice_memory/domain/use_cases/audio/stop_recording_use_case.dart'
    as _i499;
import 'package:voice_memory/domain/use_cases/auth/sign_in_with_email_use_case.dart'
    as _i813;
import 'package:voice_memory/domain/use_cases/auth/sign_in_with_google_use_case.dart'
    as _i852;
import 'package:voice_memory/domain/use_cases/cloud/delete_from_cloud_use_case.dart'
    as _i969;
import 'package:voice_memory/domain/use_cases/cloud/sync_recordings_use_case.dart'
    as _i964;
import 'package:voice_memory/domain/use_cases/cloud/upload_recording_use_case.dart'
    as _i904;
import 'package:voice_memory/presentation/globals/global_states/auth/auth_bloc.dart'
    as _i742;
import 'package:voice_memory/presentation/globals/global_states/system/system_bloc.dart'
    as _i414;
import 'package:voice_memory/presentation/pages/home/bloc/home_bloc.dart'
    as _i980;
import 'package:voice_memory/presentation/pages/splash/bloc/splash_bloc.dart'
    as _i538;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final appModule = _$AppModule();
    gh.lazySingleton<_i414.SystemBloc>(() => _i414.SystemBloc());
    gh.lazySingleton<_i1039.AudioRecorder>(() => appModule.audioRecorder);
    gh.lazySingleton<_i501.AudioPlayer>(() => appModule.audioPlayer);
    gh.lazySingleton<_i706.Uuid>(() => appModule.uuid);
    gh.lazySingleton<_i974.FirebaseFirestore>(
        () => appModule.firebaseFirestore);
    gh.lazySingleton<_i59.FirebaseAuth>(() => appModule.firebaseAuth);
    gh.lazySingleton<_i457.FirebaseStorage>(() => appModule.firebaseStorage);
    gh.lazySingleton<_i116.GoogleSignIn>(() => appModule.googleSignIn);
    gh.lazySingleton<_i152.AudioRepository>(() => _i101.AudioRepositoryImpl(
          localDataSource: gh<_i1020.LocalDataSource>(),
          audioRecorder: gh<_i1039.AudioRecorder>(),
          audioPlayer: gh<_i501.AudioPlayer>(),
          uuid: gh<_i706.Uuid>(),
        ));
    gh.lazySingleton<_i827.GetRecordingsUseCase>(
        () => _i827.GetRecordingsUseCase(gh<_i152.AudioRepository>()));
    gh.lazySingleton<_i1003.GetPlaybackPositionUseCase>(
        () => _i1003.GetPlaybackPositionUseCase(gh<_i152.AudioRepository>()));
    gh.lazySingleton<_i886.PausePlaybackUseCase>(
        () => _i886.PausePlaybackUseCase(gh<_i152.AudioRepository>()));
    gh.lazySingleton<_i770.StartRecordingUseCase>(
        () => _i770.StartRecordingUseCase(gh<_i152.AudioRepository>()));
    gh.lazySingleton<_i499.StopRecordingUseCase>(
        () => _i499.StopRecordingUseCase(gh<_i152.AudioRepository>()));
    gh.lazySingleton<_i125.StopPlaybackUseCase>(
        () => _i125.StopPlaybackUseCase(gh<_i152.AudioRepository>()));
    gh.lazySingleton<_i252.GetPlaybackStateUseCase>(
        () => _i252.GetPlaybackStateUseCase(gh<_i152.AudioRepository>()));
    gh.lazySingleton<_i392.PlayRecordingUseCase>(
        () => _i392.PlayRecordingUseCase(gh<_i152.AudioRepository>()));
    gh.lazySingleton<_i345.SeekToUseCase>(
        () => _i345.SeekToUseCase(gh<_i152.AudioRepository>()));
    gh.lazySingleton<_i285.DeleteRecordingUseCase>(
        () => _i285.DeleteRecordingUseCase(gh<_i152.AudioRepository>()));
    gh.lazySingleton<_i84.FirebaseDataSource>(() => _i84.FirebaseDataSourceImpl(
          firebaseAuth: gh<_i59.FirebaseAuth>(),
          firebaseStorage: gh<_i457.FirebaseStorage>(),
          googleSignIn: gh<_i116.GoogleSignIn>(),
        ));
    gh.lazySingleton<_i452.CloudRepository>(() => _i1004.CloudRepositoryImpl(
          firebaseDataSource: gh<_i84.FirebaseDataSource>(),
          localDataSource: gh<_i1020.LocalDataSource>(),
          firestore: gh<_i974.FirebaseFirestore>(),
        ));
    gh.lazySingleton<_i964.SyncRecordingsUseCase>(
        () => _i964.SyncRecordingsUseCase(gh<_i452.CloudRepository>()));
    gh.lazySingleton<_i969.DeleteFromCloudUseCase>(
        () => _i969.DeleteFromCloudUseCase(gh<_i452.CloudRepository>()));
    gh.lazySingleton<_i904.UploadRecordingUseCase>(
        () => _i904.UploadRecordingUseCase(gh<_i452.CloudRepository>()));
    gh.lazySingleton<_i461.AuthRepository>(() => _i990.AuthRepositoryImpl(
          remoteDataSource: gh<_i84.FirebaseDataSource>(),
          localDataSource: gh<_i1020.LocalDataSource>(),
        ));
    gh.factory<_i980.HomeBloc>(() => _i980.HomeBloc(
          getRecordingsUseCase: gh<_i827.GetRecordingsUseCase>(),
          startRecordingUseCase: gh<_i770.StartRecordingUseCase>(),
          stopRecordingUseCase: gh<_i499.StopRecordingUseCase>(),
          playRecordingUseCase: gh<_i392.PlayRecordingUseCase>(),
          pausePlaybackUseCase: gh<_i886.PausePlaybackUseCase>(),
          stopPlaybackUseCase: gh<_i125.StopPlaybackUseCase>(),
          seekToUseCase: gh<_i345.SeekToUseCase>(),
          deleteRecordingUseCase: gh<_i285.DeleteRecordingUseCase>(),
          uploadRecordingUseCase: gh<_i904.UploadRecordingUseCase>(),
          syncRecordingsUseCase: gh<_i964.SyncRecordingsUseCase>(),
          deleteFromCloudUseCase: gh<_i969.DeleteFromCloudUseCase>(),
          getPlaybackPositionUseCase: gh<_i1003.GetPlaybackPositionUseCase>(),
          getPlaybackStateUseCase: gh<_i252.GetPlaybackStateUseCase>(),
        ));
    gh.lazySingleton<_i813.SignInWithEmailUseCase>(
        () => _i813.SignInWithEmailUseCase(gh<_i461.AuthRepository>()));
    gh.lazySingleton<_i852.SignInWithGoogleUseCase>(
        () => _i852.SignInWithGoogleUseCase(gh<_i461.AuthRepository>()));
    gh.lazySingleton<_i742.AuthBloc>(
        () => _i742.AuthBloc(authRepository: gh<_i461.AuthRepository>()));
    gh.factory<_i538.SplashBloc>(
        () => _i538.SplashBloc(authBloc: gh<_i742.AuthBloc>()));
    return this;
  }
}

class _$AppModule extends _i499.AppModule {}
