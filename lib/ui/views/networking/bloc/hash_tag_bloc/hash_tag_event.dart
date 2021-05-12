part of 'hash_tag_bloc.dart';

abstract class HashTagEvent extends Equatable {
  const HashTagEvent();

  @override
  List<Object> get props => [];
}

class HashTagLoad extends HashTagEvent {
  final String tagName;

  HashTagLoad(this.tagName);
}

class LoadScreenDataEvent extends HashTagEvent {
  final int skip;
  final int take;
  LoadScreenDataEvent(this.skip, this.take);
}

class LoadMoreDataEvent extends HashTagEvent {
  final int skip;
  final int take;
  LoadMoreDataEvent(this.skip, this.take);
}

class FollowHashTag extends HashTagEvent {
  final String tagName;

  FollowHashTag(this.tagName);
}

class UnfollowHashTag extends HashTagEvent {
  final String tagName;

  UnfollowHashTag(this.tagName);
}
