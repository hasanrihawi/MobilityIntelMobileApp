part of 'post_card_bloc.dart';

abstract class PostCardEvent extends Equatable {
  const PostCardEvent();

  @override
  List<Object> get props => [];
}

class LikePostCardEvent extends PostCardEvent {
  final String postId;
  LikePostCardEvent(this.postId);
}

class UnlikePostCardEvent extends PostCardEvent {
  final String postId;
  UnlikePostCardEvent(this.postId);
}
