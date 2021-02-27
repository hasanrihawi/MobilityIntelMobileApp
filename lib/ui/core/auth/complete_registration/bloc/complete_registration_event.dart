import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

@immutable
abstract class ComplateRegistrationEvent extends Equatable {
  const ComplateRegistrationEvent();

  @override
  List<Object> get props => [];
}

class SubmitProfileEvent extends ComplateRegistrationEvent {
  final String fullName;
  final String businessName;
  final String phoneNumber;

  SubmitProfileEvent(this.fullName, this.businessName, this.phoneNumber);
}
