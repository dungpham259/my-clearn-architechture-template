import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loader_overlay/loader_overlay.dart';

class AppLoadingHelper {
  static final AppLoadingHelper _instance = AppLoadingHelper._internal();
  factory AppLoadingHelper() => _instance;
  AppLoadingHelper._internal();

  static AppLoadingHelper get instance => _instance;

  void show(BuildContext context) {
    context.loaderOverlay.show(
      widgetBuilder: (progress) => _LoadingOverlay(),
    );
  }

  void close() {
    // Since we can't access context directly, we'll need to use global overlay
    // This will be handled by the caller passing context
  }

  void hideWithContext(BuildContext context) {
    context.loaderOverlay.hide();
  }
}

class _LoadingOverlay extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withValues(alpha: .5),
      child: Center(
        child: Container(
          width: 80.w,
          height: 80.w,
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: CircularProgressIndicator(
            strokeWidth: 3.w,
            valueColor: AlwaysStoppedAnimation<Color>(
              Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
      ),
    );
  }
}
