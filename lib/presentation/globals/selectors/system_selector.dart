import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voice_memory/presentation/globals/global_states/system/system_bloc.dart';
import 'package:voice_memory/presentation/globals/global_states/system/system_state.dart';

class SystemSelector extends StatelessWidget {
  final Widget Function(SystemState state) builder;

  const SystemSelector({
    super.key,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SystemBloc, SystemState>(
      buildWhen: (previous, current) =>
          previous.themeMode != current.themeMode || previous.locale != current.locale,
      builder: (context, state) {
        return builder(state);
      },
    );
  }
}
