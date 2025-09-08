import 'package:equatable/equatable.dart';

abstract class BaseState extends Equatable {
  const BaseState();

  @override
  List<Object?> get props => [];
}

abstract class LoadingState extends BaseState {
  const LoadingState();
}

abstract class ErrorState extends BaseState {
  final String message;
  final String? code;
  
  const ErrorState({
    required this.message,
    this.code,
  });

  @override
  List<Object?> get props => [message, code];
}

abstract class SuccessState extends BaseState {
  const SuccessState();
}