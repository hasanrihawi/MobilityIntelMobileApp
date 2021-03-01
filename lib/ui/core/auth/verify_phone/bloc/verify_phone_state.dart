import 'package:equatable/equatable.dart';

abstract class VerifyPhoneState extends Equatable {
  const VerifyPhoneState();

  @override
  List<Object> get props => [];
}

class VerifyPhoneInitial extends VerifyPhoneState {}

class VerifyPhoneLoading extends VerifyPhoneState {}

class VerifyPhoneSuccess extends VerifyPhoneState {}

class VerifyPhoneFailed extends VerifyPhoneState {}

class VerifyPhoneCodeResent extends VerifyPhoneState {}

class VerifyPhoneError extends VerifyPhoneState {
  final String errorMessage;

  VerifyPhoneError(this.errorMessage);
}
