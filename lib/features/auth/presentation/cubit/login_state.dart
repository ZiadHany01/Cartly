import 'package:equatable/equatable.dart';

sealed class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object?> get props => [];
}

final class LoginInitial extends LoginState {
  const LoginInitial();
}

final class LoginLoading extends LoginState {
  const LoginLoading();
}

final class LoginSuccess extends LoginState {
  const LoginSuccess();
}

final class LoginPasswordResetSent extends LoginState {
  const LoginPasswordResetSent({required this.email});

  final String email;

  @override
  List<Object?> get props => [email];
}

final class LoginError extends LoginState {
  const LoginError({required this.message});

  final String message;

  @override
  List<Object?> get props => [message];
}
