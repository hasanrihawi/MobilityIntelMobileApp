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
  final Profile userInfo;
  final UserSocialSummary userSocialSummary;
  ProfileLoadingFinished(
      this.globalPosts, this.userInfo, this.userSocialSummary);
}

class Error extends ProfileState {
  final String errorMessage;

  Error(this.errorMessage);
}
