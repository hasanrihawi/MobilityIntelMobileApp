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

///Image Upload steps
class AccountInfoUploading extends AccountInfoState {
  AccountInfoUploading(Profile payload) : super(payload);
}

class AccountInfoSuccessUpload extends AccountInfoState {
  final String newImageUrl;
  AccountInfoSuccessUpload(this.newImageUrl, Profile payload) : super(payload);
}

class AccountInfoFailedUpload extends AccountInfoState {
  AccountInfoFailedUpload(Profile payload) : super(payload);
}
