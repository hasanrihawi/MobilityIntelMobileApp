part of 'post_card_bloc.dart';

abstract class PostCardState extends Equatable {
  const PostCardState();

  @override
  List<Object> get props => [];
}

class PostCardInitial extends PostCardState {}

class PostCardLoading extends PostCardState {
  final String referenceId;

  PostCardLoading(this.referenceId);
}

class PostCardError extends PostCardState {}

class PostCardLiked extends PostCardState {
  final String referenceId;

  PostCardLiked(this.referenceId);
}

class PostCardUnliked extends PostCardState {
  final String referenceId;

  PostCardUnliked(this.referenceId);
}
