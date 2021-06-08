part of 'followers_bloc.dart';

abstract class FollowersState extends Equatable {
  const FollowersState();

  @override
  List<Object> get props => [];
}

class FollowersInitial extends FollowersState {}

class Loading extends FollowersState {}

class SecreenLoaded extends FollowersState {
  final List<UserBrief> followers;
  final List<UserBrief> following;

  SecreenLoaded({this.followers, this.following});
}

class Error extends FollowersState {
  final String errorMessage;

  Error(this.errorMessage);
}
