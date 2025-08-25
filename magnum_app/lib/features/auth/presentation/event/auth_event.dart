import 'package:magnum_app/features/auth/domain/entities/user.dart';

sealed class LoginEvent {}

class LoginWithEmailPasswordEvent implements LoginEvent {
  final UserEntity user;
  LoginWithEmailPasswordEvent({required this.user,});
}

class SingUpEvent implements LoginEvent {
  final UserEntity user;
  SingUpEvent({required this.user,});
}


class LogoutEvent implements LoginEvent {
  LogoutEvent();
}