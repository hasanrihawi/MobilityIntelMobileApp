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

class PostCardDeleting extends PostCardState {
  final String referenceId;

  PostCardDeleting(this.referenceId);
}

class PostCardDeleted extends PostCardState {
  final String referenceId;

  PostCardDeleted(this.referenceId);
}

class PostCardReporting extends PostCardState {
  final String referenceId;

  PostCardReporting(this.referenceId);
}

class PostCardReported extends PostCardState {
  final String referenceId;

  PostCardReported(this.referenceId);
}
