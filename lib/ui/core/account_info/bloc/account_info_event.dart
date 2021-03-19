part of 'account_info_bloc.dart';

abstract class AccountInfoEvent extends Equatable {
  const AccountInfoEvent();

  @override
  List<Object> get props => [];
}

class SaveAccountInfoEvent extends AccountInfoEvent {
  final Profile payload;

  SaveAccountInfoEvent(this.payload);
}

class LoadAccountInfoEvent extends AccountInfoEvent {}

//class AccountInfoOpenedEvent extends AccountInfoEvent {}
