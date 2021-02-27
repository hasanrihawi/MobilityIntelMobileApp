import 'package:equatable/equatable.dart';

abstract class CompleteRegistrationState extends Equatable {
  const CompleteRegistrationState();

  @override
  List<Object> get props => [];
}

class RegistrationProfileInitial extends CompleteRegistrationState {}

class RegistrationProfileLoading extends CompleteRegistrationState {}

class RegistrationProfileComplated extends CompleteRegistrationState {}

class RegistrationProfileError extends CompleteRegistrationState {
  final String errorMessage;

  RegistrationProfileError(this.errorMessage);
}
