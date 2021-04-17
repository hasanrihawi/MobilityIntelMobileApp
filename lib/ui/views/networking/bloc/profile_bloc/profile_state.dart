part of 'profile_bloc.dart';

abstract class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object> get props => [];
}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoadingFinished extends ProfileState {
  final ResponseResult<PostForReturn> globalPosts;
  final UserSocialSummary userSocialSummary;
  final bool isSelfProfile;
  ProfileLoadingFinished(
      this.globalPosts, this.userSocialSummary, this.isSelfProfile);
}

class FollowingUserFinished extends ProfileState {}

class Error extends ProfileState {
  final String errorMessage;

  Error(this.errorMessage);
}
