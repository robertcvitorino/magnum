import 'package:equatable/equatable.dart';

sealed class AuthState extends Equatable {
  const AuthState();
  @override
  List<Object?> get props => [];
}

class AuthStartState extends AuthState {}

class LoadingState extends AuthState {}

class SucessState extends AuthState {
  final dynamic message;
  const SucessState({required this.message});

  @override
  List<Object?> get props => [message];
}

class LogoutSucessState extends AuthState {
  const LogoutSucessState();
}

class ErrorState extends AuthState {
  final dynamic exception;

  const ErrorState({required this.exception});
}
