part of 'business_profile_bloc.dart';

abstract class BusinessProfileEvent extends Equatable {
  const BusinessProfileEvent();

  @override
  List<Object> get props => [];
}

class LoadBusinessProfileEvent extends BusinessProfileEvent {
  final String businessName;

  LoadBusinessProfileEvent(this.businessName);
}
