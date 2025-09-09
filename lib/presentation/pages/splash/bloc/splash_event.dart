import 'package:freezed_annotation/freezed_annotation.dart';

part 'splash_event.freezed.dart';

@freezed
abstract class SplashEvent with _$SplashEvent {
  const factory SplashEvent.started() = SplashStarted;
  const factory SplashEvent.navigateToHome() = NavigateToHome;
  const factory SplashEvent.navigateToSignIn() = NavigateToSignIn;
}
