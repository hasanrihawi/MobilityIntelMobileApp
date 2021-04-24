part of 'postdetails_bloc.dart';

abstract class PostdetailsEvent extends Equatable {
  const PostdetailsEvent();

  @override
  List<Object> get props => [];
}

class SaveNewCommentEvent extends PostdetailsEvent {
  final CommentForAdd commentForAdd;
  SaveNewCommentEvent(this.commentForAdd);
}
