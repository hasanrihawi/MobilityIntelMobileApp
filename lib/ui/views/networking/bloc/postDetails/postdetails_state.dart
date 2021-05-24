part of 'postdetails_bloc.dart';

abstract class PostDetailsState extends Equatable {
  const PostDetailsState();

  @override
  List<Object> get props => [];
}

class PostdetailsInitial extends PostDetailsState {}

class PostdetailsLoaded extends PostDetailsState {
  final String currentUserId;

  PostdetailsLoaded(this.currentUserId);
}

class CommentAdding extends PostDetailsState {}

class CommentAdded extends PostDetailsState {
  final Comment comment;

  CommentAdded(this.comment) : super();
}

class Error extends PostDetailsState {
  final String errorMessage;

  Error(this.errorMessage) : super();
}
