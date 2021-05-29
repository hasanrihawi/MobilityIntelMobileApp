part of 'post_card_bloc.dart';

abstract class PostCardEvent extends Equatable {
  const PostCardEvent();

  @override
  List<Object> get props => [];
}

class LikePostCardEvent extends PostCardEvent {
  final String referenceId;
  LikePostCardEvent(this.referenceId);
}

class UnlikePostCardEvent extends PostCardEvent {
  final String referenceId;
  UnlikePostCardEvent(this.referenceId);
}

class DeletePostCardEvent extends PostCardEvent {
  final String referenceId;
  DeletePostCardEvent(this.referenceId);
}

class ReportPostCardEvent extends PostCardEvent {
  final String referenceId;
  final int reportType;
  ReportPostCardEvent(this.referenceId, this.reportType);
}
