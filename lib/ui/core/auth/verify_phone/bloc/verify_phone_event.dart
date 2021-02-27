import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

@immutable
abstract class VerifyPhoneEvent extends Equatable {
  const VerifyPhoneEvent();

  @override
  List<Object> get props => [];
}

class CheckCodeEvent extends VerifyPhoneEvent {
  final String code;

  CheckCodeEvent(this.code);
}

class ReSendCodeEvent extends VerifyPhoneEvent {}
