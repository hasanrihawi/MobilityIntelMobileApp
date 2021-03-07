import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

@immutable
abstract class InitialTagsEvent extends Equatable {
  const InitialTagsEvent();

  @override
  List<Object> get props => [];
}

class InitialTagsLoadOptions extends InitialTagsEvent {
  InitialTagsLoadOptions();
}

class InitialTagsSubmit extends InitialTagsEvent {
  final List<String> tags;

  InitialTagsSubmit(this.tags);
}
