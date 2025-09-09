import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:voice_memory/presentation/navigation/auth_navigation_guard.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.graphic_eq,
                size: 100.w,
                color: Theme.of(context).colorScheme.primary,
              ),
              SizedBox(height: 32.h),
              Text(
                'Chào mừng đến với Voice Memory',
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16.h),
              Text(
                'Ghi âm, lưu trữ và chia sẻ những khoảnh khắc âm thanh đáng nhớ với tính năng đồng bộ cloud.',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.grey,
                    ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 48.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    context.go(AppRoutes.signIn);
                  },
                  child: const Text('Bắt đầu'),
                ),
              ),
              SizedBox(height: 16.h),
              TextButton(
                onPressed: () {
                  context.go(AppRoutes.home);
                },
                child: const Text('Dùng thử mà không cần đăng ký'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
