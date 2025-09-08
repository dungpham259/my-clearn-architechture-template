import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:voice_memory/presentation/globals/global_states/auth/auth_bloc.dart';
import 'package:voice_memory/presentation/globals/listeners/system_listener.dart';
import 'package:voice_memory/presentation/globals/selectors/system_selector.dart';
import 'package:voice_memory/presentation/navigation/app_router.dart';
import 'package:voice_memory/presentation/theme/app_theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GlobalLoaderOverlay(
      child: SystemListener(
        child: SystemSelector(
          builder: (state) {
            final authBloc = context.read<AuthBloc>();
            final router = AppRouter.create(authBloc);
            return MaterialApp.router(
              title: 'Voice Memory',
              debugShowCheckedModeBanner: false,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: state.themeMode,
              locale: state.locale,
              routerConfig: router,
            );
          },
        ),
      ),
    );
  }
}
