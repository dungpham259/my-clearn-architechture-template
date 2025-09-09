import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:voice_memory/presentation/navigation/auth_navigation_guard.dart';
import 'package:voice_memory/presentation/pages/splash/bloc/splash_bloc.dart';
import 'package:voice_memory/presentation/pages/splash/bloc/splash_event.dart';
import 'package:voice_memory/presentation/pages/splash/bloc/splash_state.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    context.read<SplashBloc>().add(const SplashEvent.started());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashBloc, SplashState>(
      listener: (context, state) {
        state.when(
          initial: () {},
          navigateToHome: () => context.go(AppRoutes.home),
          navigateToSignIn: () => context.go(AppRoutes.signIn),
        );
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.primary,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.mic,
                size: 64.w,
                color: Colors.white,
              ),
              SizedBox(height: 16.h),
              Text(
                'Voice Memory',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      color: Colors.white,
                    ),
              ),
              SizedBox(height: 8.h),
              Text(
                'Ghi âm và lưu trữ những khoảnh khắc đáng nhớ',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.white70,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
