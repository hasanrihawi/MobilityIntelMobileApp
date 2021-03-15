part of 'account_info_bloc.dart';

abstract class AccountInfoState extends Equatable {
  const AccountInfoState(this.payload);
  final Profile payload;

  @override
  List<Object> get props => [];
}

class AccountInfoInitial extends AccountInfoState {
  AccountInfoInitial(Profile payload) : super(payload);
}

class AccountInfoLoading extends AccountInfoState {
  AccountInfoLoading(Profile payload) : super(payload);
}

class AccountInfoLoaded extends AccountInfoState {
  AccountInfoLoaded(Profile payload) : super(payload);
}

class AccountInfoSaving extends AccountInfoState {
  AccountInfoSaving(Profile payload) : super(payload);
}

class AccountInfoSuccess extends AccountInfoState {
  AccountInfoSuccess(Profile payload) : super(payload);
}

class AccountInfoFailed extends AccountInfoState {
  AccountInfoFailed(Profile payload) : super(payload);
}

class AccountInfoError extends AccountInfoState {
  final String errorMessage;

  AccountInfoError(this.errorMessage, Profile payload) : super(payload);
}
