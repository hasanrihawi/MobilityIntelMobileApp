import 'package:MobilityIntelMobileApp/ui/core/auth/initial_tags/model/option.dart';
import 'package:equatable/equatable.dart';

abstract class InitialTagsState extends Equatable {
  const InitialTagsState();

  @override
  List<Object> get props => [];
}

class InitialTagsInitial extends InitialTagsState {}

class InitialTagsLoading extends InitialTagsState {}

class InitialTagsOptionsLoaded extends InitialTagsState {
  final List<Option> brands;
  final List<Option> categories;
  InitialTagsOptionsLoaded(this.brands, this.categories);
}

class InitialTagsSubmited extends InitialTagsState {}

class InitialTagsError extends InitialTagsState {
  final String errorMessage;

  InitialTagsError(this.errorMessage);
}
