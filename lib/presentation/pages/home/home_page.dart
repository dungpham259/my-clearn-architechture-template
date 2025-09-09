import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:voice_memory/app_core/constants/app_constants.dart';
import 'package:voice_memory/app_core/utils/date_utils.dart';
import 'package:voice_memory/presentation/globals/global_states/auth/auth_bloc.dart';
import 'package:voice_memory/presentation/globals/global_states/auth/auth_event.dart';
import 'package:voice_memory/presentation/globals/global_states/auth/auth_state.dart';
import 'package:voice_memory/presentation/pages/home/bloc/home_bloc.dart';
import 'package:voice_memory/presentation/pages/home/bloc/home_event.dart';
import 'package:voice_memory/presentation/pages/home/bloc/home_state.dart';
import 'package:voice_memory/presentation/widgets/enhanced_recording_item.dart';
import 'package:voice_memory/presentation/widgets/recording_button.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(const HomeEvent.loadRecordings());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Voice Memory'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // TODO: Implement search
            },
            tooltip: 'Search',
          ),
          BlocBuilder<HomeBloc, HomeState>(
            builder: (context, state) {
              final isSyncing = state is HomeLoaded && state.isSyncing;
              return IconButton(
                icon: isSyncing
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.cloud_sync),
                onPressed: isSyncing
                    ? null
                    : () {
                        context.read<HomeBloc>().add(const HomeEvent.syncRecordings());
                      },
                tooltip: 'Sync with Cloud',
              );
            },
          ),
          BlocBuilder<AuthBloc, AuthState>(
            builder: (context, authState) {
              final user = authState.user;
              return PopupMenuButton<String>(
                icon: const Icon(Icons.account_circle),
                tooltip: 'User Menu',
                onSelected: (value) {
                  switch (value) {
                    case 'logout':
                      _showLogoutDialog(context);
                      break;
                    case 'profile':
                      // TODO: Navigate to profile
                      break;
                    case 'settings':
                      // TODO: Navigate to settings
                      break;
                  }
                },
                itemBuilder: (context) => [
                  // User info header
                  PopupMenuItem(
                    enabled: false,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          user?.displayName ?? user?.email ?? 'User',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        if (user?.email != null)
                          Text(
                            user?.email ?? '',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        const SizedBox(height: 8),
                        const Divider(height: 1),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'profile',
                    child: Row(
                      children: [
                        Icon(Icons.person),
                        SizedBox(width: 12),
                        Text('Profile'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'settings',
                    child: Row(
                      children: [
                        Icon(Icons.settings),
                        SizedBox(width: 12),
                        Text('Settings'),
                      ],
                    ),
                  ),
                  const PopupMenuDivider(),
                  const PopupMenuItem(
                    value: 'logout',
                    child: Row(
                      children: [
                        Icon(Icons.logout, color: Colors.red),
                        SizedBox(width: 12),
                        Text('Logout', style: TextStyle(color: Colors.red)),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
      body: BlocConsumer<HomeBloc, HomeState>(
        listener: (context, state) {
          state.maybeWhen(
            error: (message, code) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(message),
                  backgroundColor: Colors.red,
                ),
              );
            },
            orElse: () {},
          );
        },
        builder: (context, state) {
          return state.when(
            initial: () => const Center(child: Text('Chào mừng đến với Voice Memory!')),
            loading: () => const Center(child: CircularProgressIndicator()),
            loaded: (recordings,
                isRecording,
                currentRecordingId,
                recordingDuration,
                isPlaying,
                playingRecordingId,
                playbackPosition,
                playbackDuration,
                isSyncing,
                uploadingRecordingId) {
              return Column(
                children: [
                  // Recording Controls
                  Container(
                    padding: EdgeInsets.all(AppConstants.defaultPadding.w),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withValues(alpha: 0.1),
                          spreadRadius: 1,
                          blurRadius: 5,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        if (isRecording) ...[
                          Text(
                            'Đang ghi âm...',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            AppDateUtils.formatDuration(recordingDuration),
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  color: Colors.red,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          SizedBox(height: 16.h),
                        ],
                        RecordingButton(
                          isRecording: isRecording,
                          onStartRecording: () {
                            context.read<HomeBloc>().add(const HomeEvent.startRecording());
                          },
                          onStopRecording: () {
                            context.read<HomeBloc>().add(const HomeEvent.stopRecording());
                          },
                        ),
                      ],
                    ),
                  ),

                  // Recordings List
                  Expanded(
                    child: recordings.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.mic_none,
                                  size: 64.w,
                                  color: Colors.grey,
                                ),
                                SizedBox(height: 16.h),
                                Text(
                                  'Chưa có ghi âm nào',
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                        color: Colors.grey,
                                      ),
                                ),
                                SizedBox(height: 8.h),
                                Text(
                                  'Nhấn nút ghi âm để bắt đầu',
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                        color: Colors.grey,
                                      ),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            padding: EdgeInsets.all(AppConstants.defaultPadding.w),
                            itemCount: recordings.length,
                            itemBuilder: (context, index) {
                              final recording = recordings[index];
                              final isCurrentlyPlaying =
                                  isPlaying && playingRecordingId == recording.id;
                              final isCurrentlyUploading = uploadingRecordingId == recording.id;

                              return EnhancedRecordingItem(
                                recording: recording,
                                isPlaying: isCurrentlyPlaying,
                                currentPosition:
                                    isCurrentlyPlaying ? playbackPosition : Duration.zero,
                                totalDuration: recording.duration,
                                onPlay: () {
                                  context.read<HomeBloc>().add(
                                        HomeEvent.playRecording(recording.id),
                                      );
                                },
                                onPause: () {
                                  context.read<HomeBloc>().add(
                                        const HomeEvent.pausePlayback(),
                                      );
                                },
                                onStop: () {
                                  context.read<HomeBloc>().add(
                                        const HomeEvent.stopPlayback(),
                                      );
                                },
                                onSeek: (position) {
                                  context.read<HomeBloc>().add(
                                        HomeEvent.seekTo(position),
                                      );
                                },
                                onDelete: () {
                                  context.read<HomeBloc>().add(
                                        HomeEvent.deleteRecording(recording.id),
                                      );
                                },
                                onShare: () {
                                  // TODO: Implement share functionality
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content: Text('Share functionality coming soon!')),
                                  );
                                },
                                onUploadToCloud: recording.cloudUrl == null && !isCurrentlyUploading
                                    ? () {
                                        context.read<HomeBloc>().add(
                                              HomeEvent.uploadRecording(recording),
                                            );
                                      }
                                    : null,
                              );
                            },
                          ),
                  ),
                ],
              );
            },
            error: (message, code) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 64,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Đã xảy ra lỗi',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.grey,
                          ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<HomeBloc>().add(const HomeEvent.loadRecordings());
                      },
                      child: const Text('Thử lại'),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Đăng xuất'),
          content: const Text('Bạn có chắc chắn muốn đăng xuất?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: const Text('Hủy'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                context.read<AuthBloc>().add(const AuthEvent.signOut());
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
              ),
              child: const Text('Đăng xuất'),
            ),
          ],
        );
      },
    );
  }
}
