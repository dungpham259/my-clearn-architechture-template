import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:voice_memory/app_core/exception/app_exception.dart';

part 'system_event.freezed.dart';

@freezed
abstract class SystemEvent with _$SystemEvent {
  const factory SystemEvent.themeChanged(ThemeMode themeMode) = SystemThemeChanged;

  const factory SystemEvent.languageChanged(Locale locale) = SystemLanguageChanged;

  const factory SystemEvent.errorOccurred(AppException error) = SystemErrorOccurred;

  const factory SystemEvent.resetAction() = SystemEventResetAction;

  const factory SystemEvent.handleCommonCase({
    required SystemEventCommonCaseType type,
  }) = SystemEventHandleCommonCase;

  const factory SystemEvent.updateAppActive(bool isActive) = SystemEventUpdateAppActive;
}

@freezed
abstract class SystemEventCommonCaseType with _$SystemEventCommonCaseType {
  const factory SystemEventCommonCaseType.showLoading({
    required bool isShow,
  }) = SystemEventCommonCaseOnShowLoading;
}
