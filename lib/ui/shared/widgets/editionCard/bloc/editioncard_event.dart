part of 'editioncard_bloc.dart';

abstract class EditioncardEvent extends Equatable {
  const EditioncardEvent();

  @override
  List<Object> get props => [];
}

class AddToWatchList extends EditioncardEvent {
  final String editionReferenceId;

  AddToWatchList(this.editionReferenceId);
}

class RemoveFromWatchList extends EditioncardEvent {
  final String editionReferenceId;

  RemoveFromWatchList(this.editionReferenceId);
}
