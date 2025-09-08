import 'dart:async';

import 'package:flutter/material.dart';
import 'package:voice_memory/app_core/bases/base_cubit.dart';
import 'package:voice_memory/app_core/exception/app_exception.dart';
import 'package:voice_memory/presentation/globals/global_states/system/system_event.dart';
import 'package:voice_memory/presentation/globals/global_states/system/system_state.dart';

class SystemBloc extends BaseCubit<SystemState> {
  SystemBloc({
    ThemeMode? themeMode,
    Locale? locale,
  }) : super(SystemState(
          themeMode: themeMode ?? ThemeMode.system,
          locale: locale ?? const Locale('vi', 'VN'),
        )) {
    // Don't call superclass methods in constructor to avoid circular dependency
  }

  void add(SystemEvent event) {
    event.when(
      themeChanged: _onThemeChanged,
      languageChanged: _onLanguageChanged,
      errorOccurred: _onErrorOccurred,
      resetAction: _onResetAction,
      handleCommonCase: _onHandleCommonCase,
      updateAppActive: _onUpdateAppActive,
    );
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

  Future<void> _onThemeChanged(ThemeMode themeMode) async {
    emit(state.copyWith(
      themeMode: themeMode,
      action: SystemStateActionChangeTheme(themeMode: themeMode),
    ));
  }

  Future<void> _onLanguageChanged(Locale locale) async {
    emit(state.copyWith(
      locale: locale,
      action: SystemStateActionChangeLanguage(locale: locale),
    ));
  }

  Future<void> _onErrorOccurred(AppException error) async {
    emit(state.copyWith(error: error));
  }

  void _onResetAction() {
    emit(state.copyWith(action: null));
  }

  Future<void> _onHandleCommonCase(SystemEventCommonCaseType type) async {
    try {
      if (type is SystemEventCommonCaseOnShowLoading) {
        _onHandleShowLoading(type);
      }
    } finally {
      // Auto reset action after handling
      Timer(const Duration(milliseconds: 100), () {
        add(const SystemEvent.resetAction());
      });
    }
  }

  void _onHandleShowLoading(SystemEventCommonCaseOnShowLoading event) {
    emit(state.copyWith(
      action: SystemStateActionShowLoading(isShow: event.isShow),
    ));
  }

  void _onUpdateAppActive(bool isActive) {
    emit(state.copyWith(isAppActive: isActive));
  }
}
