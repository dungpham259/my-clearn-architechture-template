import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voice_memory/app_core/helper/app_loading_helper.dart';
import 'package:voice_memory/presentation/globals/global_states/system/system_bloc.dart';
import 'package:voice_memory/presentation/globals/global_states/system/system_state.dart';

class SystemListener extends StatelessWidget {
  final Widget child;

  const SystemListener({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return BlocListener<SystemBloc, SystemState>(
      listenWhen: (previous, current) => previous.action != current.action,
      listener: (context, state) {
        final action = state.action;
        if (action != null) {
          action.when(
            showLoading: (isShow) {
              if (isShow) {
                AppLoadingHelper.instance.show(context);
              } else {
                AppLoadingHelper.instance.hideWithContext(context);
              }
            },
            changeTheme: (themeMode) {
              // Theme change is handled by BlocBuilder in MaterialApp
            },
            changeLanguage: (locale) {
              // Language change is handled by BlocBuilder in MaterialApp
            },
          );
        }
      },
      child: child,
    );
  }
}
