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
  final List<UserBrief> blockUsers;
  final String currentUserId;
  ProfileLoadingFinished(this.globalPosts, this.userSocialSummary,
      this.isSelfProfile, this.blockUsers, this.currentUserId);
}

class FollowingUserFinished extends ProfileState {}

class UserBlocked extends ProfileState {}

class UserUnblocked extends ProfileState {}

class Error extends ProfileState {
  final String errorMessage;

  Error(this.errorMessage);
}
