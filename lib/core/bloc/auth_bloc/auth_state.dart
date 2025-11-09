part of "auth_bloc.dart";

abstract class AuthState{}

class UserEnteringPhoneNumber extends AuthState{}

class UserEnteringConfirmationCode extends AuthState{}

class UserLoggedIn extends AuthState{}

class AuthLoading extends AuthState{}

class NoInternet extends AuthState{}

class Reconnecting extends AuthState{}

class AuthError extends AuthState{
  final String error;

  AuthError(this.error);
}
