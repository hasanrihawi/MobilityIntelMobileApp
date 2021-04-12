part of 'profile_bloc.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object> get props => [];
}

class LoadScreenDataEvent extends ProfileEvent {
  final String userId;

  LoadScreenDataEvent(this.userId);
}

class FollowUserDataEvent extends ProfileEvent {
  final String userId;

  FollowUserDataEvent(this.userId);
}
