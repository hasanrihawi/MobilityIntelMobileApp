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
  ProfileLoadingFinished(this.globalPosts, this.userInfo);
}

class Error extends ProfileState {
  final String errorMessage;

  Error(this.errorMessage);
}
