part of 'editioncard_bloc.dart';

abstract class EditioncardState extends Equatable {
  const EditioncardState();

  @override
  List<Object> get props => [];
}

class EditioncardInitial extends EditioncardState {}

class Error extends EditioncardState {
  final String errorMessage;

  Error(this.errorMessage);
}

class AddingToWatchList extends EditioncardState {}

class AddedToWatchList extends EditioncardState {}

class RevmoingToWatchList extends EditioncardState {}

class RemovedToWatchList extends EditioncardState {}
