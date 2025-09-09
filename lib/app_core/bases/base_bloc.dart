import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voice_memory/app_core/di/injection.dart';
import 'package:voice_memory/app_core/exception/app_exception.dart';
import 'package:voice_memory/presentation/globals/global_states/system/system_bloc.dart';
import 'package:voice_memory/presentation/globals/global_states/system/system_event.dart';

abstract class BaseBloc<Event, State> extends Bloc<Event, State> {
  BaseBloc(super.initialState);

  bool _isDisposed = false;
  SystemBloc? _systemBloc;

  SystemBloc get systemBloc {
    _systemBloc ??= getIt<SystemBloc>();
    return _systemBloc!;
  }

  @override
  Future<void> close() {
    _isDisposed = true;
    return super.close();
  }

  @override
  void add(Event event) {
    if (_isDisposed) {
      return;
    }
    super.add(event);
  }

  @override
  void onError(Object error, StackTrace stackTrace) {
    if (error is AppException && error.isGlobal) {
      systemBloc.add(SystemEvent.errorOccurred(error));
    }
    super.onError(error, stackTrace);
  }

  void showLoading() {
    systemBloc.add(const SystemEvent.handleCommonCase(
      type: SystemEventCommonCaseOnShowLoading(isShow: true),
    ));
  }

  void hideLoading() {
    systemBloc.add(const SystemEvent.handleCommonCase(
      type: SystemEventCommonCaseOnShowLoading(isShow: false),
    ));
  }

  Future<T?> runBlocCatching<T>({
    required Future<T> Function() action,
    T Function()? onFinally,
    T Function(Object e, StackTrace s)? onError,
  }) async {
    try {
      return await action();
    } catch (error, stackTrace) {
      if (onError != null) {
        return onError(error, stackTrace);
      }

      addError(error, stackTrace);
      return null;
    } finally {
      onFinally?.call();
    }
  }
}
