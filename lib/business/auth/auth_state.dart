part of 'auth_cubit.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}
final class LoginLoading extends AuthState {}
final class LoginSuccess extends AuthState {
  final bool mailActive;
  final String route;
  LoginSuccess({required this.route,required this.mailActive});
}
final class LoginFailure extends AuthState {
  final String error;
  LoginFailure({required this.error});
}

final class SignUpLoading extends AuthState {}
final class SignUpSuccess extends AuthState {
  final String message;
  SignUpSuccess({required this.message,});
}
final class SignUpFailure extends AuthState {
  final String error;
  SignUpFailure({required this.error});
}
final class ResetPasswordLoading extends AuthState {}
final class ResetPasswordSuccess extends AuthState {
  final String message;
  ResetPasswordSuccess({required this.message,});
}
final class ResetPasswordFailure extends AuthState {
  final String error;
  ResetPasswordFailure({required this.error});
}

