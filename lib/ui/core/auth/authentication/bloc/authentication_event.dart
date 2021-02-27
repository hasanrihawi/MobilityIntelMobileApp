part of 'authentication_bloc.dart';

abstract class AuthenticationEvent extends Equatable {
  const AuthenticationEvent();

  @override
  List<Object> get props => [];
}

class AppStarted extends AuthenticationEvent {
  AppStarted() : super();

  @override
  String toString() => 'AppStarted';
}

class NewTokenRequested extends AuthenticationEvent {
  NewTokenRequested() : super();

  @override
  String toString() => 'NewTokenRequested';
}

class LoggedIn extends AuthenticationEvent {
  LoggedIn() : super();

  @override
  String toString() => 'LoggedIn';
}

class LoggedOut extends AuthenticationEvent {
  LoggedOut() : super();

  @override
  String toString() => 'LoggedOut';
}
