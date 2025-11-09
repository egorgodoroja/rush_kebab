part of "auth_bloc.dart";

abstract class AuthEvent{}

class InitAuth extends AuthEvent{}

class SignIn extends AuthEvent{
  final String phoneNumber;

  SignIn(this.phoneNumber);
}
class ConfirmCode extends AuthEvent{
  final int code;

  ConfirmCode(this.code);
}