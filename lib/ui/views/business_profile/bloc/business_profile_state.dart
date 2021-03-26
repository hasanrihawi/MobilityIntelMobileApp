part of 'business_profile_bloc.dart';

abstract class BusinessProfileState extends Equatable {
  const BusinessProfileState();

  @override
  List<Object> get props => [];
}

class BusinessProfileInitial extends BusinessProfileState {}

class BusinessProfileLoading extends BusinessProfileState {}

class BusinessProfileNotFound extends BusinessProfileState {}

class BusinessProfileError extends BusinessProfileState {
  final String errorMessage;

  BusinessProfileError(this.errorMessage) : super();
}

class BusinessProfileLoaded extends BusinessProfileState {
  final Business model;

  BusinessProfileLoaded(this.model);
}
