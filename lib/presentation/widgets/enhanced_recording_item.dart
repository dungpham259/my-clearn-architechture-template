import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:voice_memory/app_core/utils/date_utils.dart';
import 'package:voice_memory/app_core/utils/file_utils.dart';
import 'package:voice_memory/domain/entities/audio_recording.dart';
import 'package:voice_memory/presentation/theme/app_theme.dart';

class EnhancedRecordingItem extends StatefulWidget {
  final AudioRecording recording;
  final bool isPlaying;
  final Duration currentPosition;
  final Duration totalDuration;
  final VoidCallback onPlay;
  final VoidCallback onPause;
  final VoidCallback onStop;
  final Function(Duration) onSeek;
  final VoidCallback onDelete;
  final VoidCallback onShare;
  final VoidCallback? onUploadToCloud;

  const EnhancedRecordingItem({
    super.key,
    required this.recording,
    required this.isPlaying,
    required this.currentPosition,
    required this.totalDuration,
    required this.onPlay,
    required this.onPause,
    required this.onStop,
    required this.onSeek,
    required this.onDelete,
    required this.onShare,
    this.onUploadToCloud,
  });

  @override
  State<EnhancedRecordingItem> createState() => _EnhancedRecordingItemState();
}

class _EnhancedRecordingItemState extends State<EnhancedRecordingItem>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _glowController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    
    _glowController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    
    _glowAnimation = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );
    
    if (widget.isPlaying) {
      _startAnimations();
    }
  }

  @override
  void didUpdateWidget(EnhancedRecordingItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying != oldWidget.isPlaying) {
      if (widget.isPlaying) {
        _startAnimations();
      } else {
        _stopAnimations();
      }
    }
  }

  void _startAnimations() {
    _pulseController.repeat(reverse: true);
    _glowController.repeat(reverse: true);
  }

  void _stopAnimations() {
    _pulseController.stop();
    _glowController.stop();
    _pulseController.reset();
    _glowController.reset();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      child: AnimatedBuilder(
        animation: Listenable.merge([_pulseAnimation, _glowAnimation]),
        builder: (context, child) {
          return Transform.scale(
            scale: widget.isPlaying ? _pulseAnimation.value : 1.0,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppTheme.cardColor,
                    AppTheme.cardColor.withValues(alpha: 0.8),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: widget.isPlaying 
                      ? AppTheme.primaryColor.withValues(alpha: _glowAnimation.value)
                      : AppTheme.borderColor,
                  width: widget.isPlaying ? 2 : 1,
                ),
                boxShadow: widget.isPlaying ? [
                  BoxShadow(
                    color: AppTheme.primaryColor.withValues(alpha: _glowAnimation.value * 0.3),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ] : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20.r),
                child: Column(
                  children: [
                    _buildHeader(),
                    if (widget.isPlaying || widget.currentPosition.inMilliseconds > 0)
                      _buildProgressBar(),
                    _buildPlaybackControls(),
                    _buildMetadataSection(),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryColor.withValues(alpha: 0.1),
            AppTheme.secondaryColor.withValues(alpha: 0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          // Animated vinyl record icon
          Container(
            width: 60.w,
            height: 60.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppTheme.primaryColor,
                  AppTheme.secondaryColor,
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryColor.withValues(alpha: 0.5),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: widget.isPlaying
                ? RotationTransition(
                    turns: Tween(begin: 0.0, end: 1.0).animate(
                      CurvedAnimation(
                        parent: _glowController,
                        curve: Curves.linear,
                      ),
                    ),
                    child: Icon(
                      Icons.album,
                      color: Colors.white,
                      size: 30.w,
                    ),
                  )
                : Icon(
                    Icons.music_note,
                    color: Colors.white,
                    size: 30.w,
                  ),
          ),
          
          SizedBox(width: 16.w),
          
          // Title and metadata
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.recording.title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.w700,
                    shadows: widget.isPlaying ? [
                      Shadow(
                        blurRadius: 5,
                        color: AppTheme.primaryColor.withValues(alpha: 0.5),
                        offset: Offset.zero,
                      ),
                    ] : null,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 14.w,
                      color: AppTheme.textSecondary,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      AppDateUtils.formatRelativeTime(widget.recording.createdAt),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    SizedBox(width: 16.w),
                    if (widget.recording.cloudUrl != null) ...[
                      Icon(
                        Icons.cloud_done,
                        size: 14.w,
                        color: AppTheme.successColor,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        'Synced',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.successColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ] else if (widget.recording.isUploading) ...[
                      SizedBox(
                        width: 12.w,
                        height: 12.w,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation(AppTheme.warningColor),
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        'Uploading...',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.warningColor,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          
          // Options menu
          _buildOptionsMenu(),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    final progress = widget.totalDuration.inMilliseconds > 0
        ? widget.currentPosition.inMilliseconds / widget.totalDuration.inMilliseconds
        : 0.0;
    
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                AppDateUtils.formatDuration(widget.currentPosition),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppTheme.accentColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Text(
                AppDateUtils.formatDuration(widget.totalDuration),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppTheme.textSecondary,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          GestureDetector(
            onTapDown: (details) {
              final RenderBox box = context.findRenderObject() as RenderBox;
              final localPosition = box.globalToLocal(details.globalPosition);
              final progress = (localPosition.dx - 16.w) / (box.size.width - 32.w);
              final newPosition = Duration(
                milliseconds: (widget.totalDuration.inMilliseconds * progress).round(),
              );
              widget.onSeek(newPosition);
            },
            child: Container(
              height: 6.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(3.h),
                color: AppTheme.borderColor,
              ),
              child: Stack(
                children: [
                  // Progress bar background
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3.h),
                      color: AppTheme.borderColor,
                    ),
                  ),
                  // Progress bar fill
                  FractionallySizedBox(
                    widthFactor: progress.clamp(0.0, 1.0),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(3.h),
                        gradient: LinearGradient(
                          colors: [AppTheme.primaryColor, AppTheme.accentColor],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.primaryColor.withValues(alpha: 0.5),
                            blurRadius: 4,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaybackControls() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Previous/Skip back button
          _buildControlButton(
            icon: Icons.skip_previous,
            onTap: () {
              widget.onSeek(Duration.zero);
            },
            size: 32.w,
          ),
          
          SizedBox(width: 20.w),
          
          // Main play/pause button
          _buildMainPlayButton(),
          
          SizedBox(width: 20.w),
          
          // Stop button
          _buildControlButton(
            icon: Icons.stop,
            onTap: widget.onStop,
            size: 32.w,
          ),
        ],
      ),
    );
  }

  Widget _buildMainPlayButton() {
    return GestureDetector(
      onTap: widget.isPlaying ? widget.onPause : widget.onPlay,
      child: Container(
        width: 60.w,
        height: 60.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: AppTheme.primaryColor.withValues(alpha: 0.5),
              blurRadius: 15,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Icon(
          widget.isPlaying ? Icons.pause : Icons.play_arrow,
          color: Colors.white,
          size: 36.w,
        ),
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required VoidCallback onTap,
    required double size,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size + 16.w,
        height: size + 16.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppTheme.cardColor,
          border: Border.all(color: AppTheme.accentColor, width: 2),
          boxShadow: [
            BoxShadow(
              color: AppTheme.accentColor.withValues(alpha: 0.3),
              blurRadius: 8,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Icon(
          icon,
          color: AppTheme.accentColor,
          size: size,
        ),
      ),
    );
  }

  Widget _buildMetadataSection() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.cardColor,
            AppTheme.surfaceColor.withValues(alpha: 0.5),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          // Stats row
          Row(
            children: [
              _buildStatChip(
                icon: Icons.timer,
                label: AppDateUtils.formatDuration(widget.recording.duration),
                color: AppTheme.retroBlue,
              ),
              SizedBox(width: 8.w),
              _buildStatChip(
                icon: Icons.storage,
                label: FileUtils.formatFileSize(widget.recording.fileSize),
                color: AppTheme.retroOrange,
              ),
              if (widget.recording.playCount > 0) ...[
                SizedBox(width: 8.w),
                _buildStatChip(
                  icon: Icons.play_circle_outline,
                  label: '${widget.recording.playCount}x',
                  color: AppTheme.accentColor,
                ),
              ],
            ],
          ),
          
          // Tags
          if (widget.recording.tags.isNotEmpty) ...[
            SizedBox(height: 12.h),
            Wrap(
              spacing: 6.w,
              runSpacing: 6.h,
              children: widget.recording.tags.map((tag) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppTheme.secondaryColor.withValues(alpha: 0.8),
                        AppTheme.primaryColor.withValues(alpha: 0.8),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20.r),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.primaryColor.withValues(alpha: 0.3),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    tag,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
          
          // Description
          if (widget.recording.description != null && widget.recording.description!.isNotEmpty) ...[
            SizedBox(height: 12.h),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: AppTheme.surfaceColor.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: AppTheme.borderColor),
              ),
              child: Text(
                widget.recording.description!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textSecondary,
                  height: 1.4,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStatChip({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 14.w,
            color: color,
          ),
          SizedBox(width: 4.w),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionsMenu() {
    return PopupMenuButton<String>(
      icon: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppTheme.cardColor.withValues(alpha: 0.8),
          border: Border.all(color: AppTheme.borderColor),
        ),
        child: Icon(
          Icons.more_vert,
          color: AppTheme.textSecondary,
          size: 20.w,
        ),
      ),
      color: AppTheme.cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
        side: BorderSide(color: AppTheme.borderColor),
      ),
      onSelected: (value) {
        switch (value) {
          case 'share':
            widget.onShare();
            break;
          case 'upload':
            widget.onUploadToCloud?.call();
            break;
          case 'delete':
            _showDeleteDialog();
            break;
        }
      },
      itemBuilder: (context) => [
        _buildMenuItem(
          'share',
          Icons.share,
          'Share',
          AppTheme.accentColor,
        ),
        if (widget.recording.cloudUrl == null && widget.onUploadToCloud != null)
          _buildMenuItem(
            'upload',
            Icons.cloud_upload,
            'Upload to Cloud',
            AppTheme.retroBlue,
          ),
        _buildMenuItem(
          'delete',
          Icons.delete_outline,
          'Delete',
          AppTheme.errorColor,
        ),
      ],
    );
  }

  PopupMenuItem<String> _buildMenuItem(
    String value,
    IconData icon,
    String text,
    Color color,
  ) {
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(icon, color: color, size: 20.w),
          SizedBox(width: 12.w),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.cardColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
          side: BorderSide(color: AppTheme.borderColor),
        ),
        title: Text(
          'Delete Recording?',
          style: TextStyle(
            color: AppTheme.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Text(
          'Are you sure you want to delete "${widget.recording.title}"? This action cannot be undone.',
          style: TextStyle(
            color: AppTheme.textSecondary,
            height: 1.4,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: Text(
              'Cancel',
              style: TextStyle(color: AppTheme.textSecondary),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              context.pop();
              widget.onDelete();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorColor,
              foregroundColor: Colors.white,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}