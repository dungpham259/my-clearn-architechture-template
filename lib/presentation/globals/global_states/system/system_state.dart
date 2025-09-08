import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:voice_memory/app_core/exception/app_exception.dart';

part 'system_state.freezed.dart';

@freezed
abstract class SystemState with _$SystemState {
  const factory SystemState({
    @Default(ThemeMode.system) ThemeMode themeMode,
    @Default(Locale('en', 'US')) Locale locale,
    AppException? error,
    SystemStateAction? action,
    @Default(false) bool isAppActive,
    @Default('1.0.0') String appVersion,
  }) = _SystemState;
}

@freezed
abstract class SystemStateAction with _$SystemStateAction {
  const factory SystemStateAction.showLoading({
    required bool isShow,
  }) = SystemStateActionShowLoading;

  const factory SystemStateAction.changeTheme({
    required ThemeMode themeMode,
  }) = SystemStateActionChangeTheme;

  const factory SystemStateAction.changeLanguage({
    required Locale locale,
  }) = SystemStateActionChangeLanguage;
}
