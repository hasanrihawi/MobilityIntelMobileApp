part of 'profile_bloc.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object> get props => [];
}

class ProfileLoadScreenDataEvent extends ProfileEvent {
  final String userId;

  ProfileLoadScreenDataEvent(this.userId);
}

class FollowUserDataEvent extends ProfileEvent {
  final String userId;

  FollowUserDataEvent(this.userId);
}

class UnfollowUserDataEvent extends ProfileEvent {
  final String userId;

  UnfollowUserDataEvent(this.userId);
}

class BlockUserDataEvent extends ProfileEvent {
  final String userId;

  BlockUserDataEvent(this.userId);
}

class UnblockUserDataEvent extends ProfileEvent {
  final String userId;

  UnblockUserDataEvent(this.userId);
}
