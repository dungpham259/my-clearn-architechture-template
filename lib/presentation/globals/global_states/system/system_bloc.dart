import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voice_memory/app_core/bases/base_bloc.dart';
import 'package:voice_memory/presentation/globals/global_states/system/system_event.dart';
import 'package:voice_memory/presentation/globals/global_states/system/system_state.dart';

class SystemBloc extends BaseBloc<SystemEvent, SystemState> {
  SystemBloc({
    ThemeMode? themeMode,
    Locale? locale,
  }) : super(SystemState(
          themeMode: themeMode ?? ThemeMode.system,
          locale: locale ?? const Locale('vi', 'VN'),
        )) {
    on<SystemThemeChanged>(_onThemeChanged);
    on<SystemLanguageChanged>(_onLanguageChanged);
    on<SystemErrorOccurred>(_onErrorOccurred);
    on<SystemEventResetAction>(_onResetAction);
    on<SystemEventHandleCommonCase>(_onHandleCommonCase);
    on<SystemEventUpdateAppActive>(_onUpdateAppActive);
  }

  @override
  void onError(Object error, StackTrace stackTrace) {
    // Override to prevent circular dependency with SystemBloc
    super.onError(error, stackTrace);
  }

  @override
  void showLoading() {
    // Override to prevent circular dependency
    add(const SystemEvent.handleCommonCase(
      type: SystemEventCommonCaseOnShowLoading(isShow: true),
    ));
  }

  @override
  void hideLoading() {
    // Override to prevent circular dependency
    add(const SystemEvent.handleCommonCase(
      type: SystemEventCommonCaseOnShowLoading(isShow: false),
    ));
  }

  Future<void> _onThemeChanged(SystemThemeChanged event, Emitter<SystemState> emit) async {
    emit(state.copyWith(
      themeMode: event.themeMode,
      action: SystemStateActionChangeTheme(themeMode: event.themeMode),
    ));
  }

  Future<void> _onLanguageChanged(SystemLanguageChanged event, Emitter<SystemState> emit) async {
    emit(state.copyWith(
      locale: event.locale,
      action: SystemStateActionChangeLanguage(locale: event.locale),
    ));
  }

  Future<void> _onErrorOccurred(SystemErrorOccurred event, Emitter<SystemState> emit) async {
    emit(state.copyWith(error: event.error));
  }

  void _onResetAction(SystemEventResetAction event, Emitter<SystemState> emit) {
    emit(state.copyWith(action: null));
  }

  Future<void> _onHandleCommonCase(SystemEventHandleCommonCase event, Emitter<SystemState> emit) async {
    try {
      if (event.type is SystemEventCommonCaseOnShowLoading) {
        _onHandleShowLoading(event.type as SystemEventCommonCaseOnShowLoading, emit);
      }
    } finally {
      // Auto reset action after handling
      Timer(const Duration(milliseconds: 100), () {
        add(const SystemEvent.resetAction());
      });
    }
  }

  void _onHandleShowLoading(SystemEventCommonCaseOnShowLoading event, Emitter<SystemState> emit) {
    emit(state.copyWith(
      action: SystemStateActionShowLoading(isShow: event.isShow),
    ));
  }

  void _onUpdateAppActive(SystemEventUpdateAppActive event, Emitter<SystemState> emit) {
    emit(state.copyWith(isAppActive: event.isActive));
  }
}
