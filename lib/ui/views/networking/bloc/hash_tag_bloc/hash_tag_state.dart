part of 'hash_tag_bloc.dart';

abstract class HashTagState extends Equatable {
  const HashTagState();

  @override
  List<Object> get props => [];
}

class HashTagInitial extends HashTagState {}

class HashTagLoading extends HashTagState {}

class HashTagSummaryLoaded extends HashTagState {
  final HashTagSummary result;
  final ResponseResult<PostForReturn> globalPosts;
  final String userReferenceId;
  HashTagSummaryLoaded(this.result, this.globalPosts, this.userReferenceId);
}

class LoadMoreDataFinished extends HashTagState {
  final ResponseResult<PostForReturn> globalPosts;
  LoadMoreDataFinished(this.globalPosts);
}

class LoadMoreDataLoading extends HashTagState {}

class HashTagError extends HashTagState {
  final String errorMessage;

  HashTagError(this.errorMessage) : super();
}

class FollowingHashTag extends HashTagState {
  FollowingHashTag();
}

class UnfollowingHashTag extends HashTagState {
  UnfollowingHashTag();
}
