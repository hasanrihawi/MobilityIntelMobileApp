part of 'networking_bloc.dart';

abstract class NetworkingState extends Equatable {
  const NetworkingState();

  @override
  List<Object> get props => [];
}

class NetworkingInitial extends NetworkingState {}

class NetworkingLoading extends NetworkingState {}

class LoadMoreDataLoading extends NetworkingState {}

class NetworkingLoadingFinished extends NetworkingState {
  final ResponseResult<PostForReturn> globalPosts;
  final UserSocialSummary userInfo;
  final List<BrandsDaily> brandsDailyList;
  NetworkingLoadingFinished(
      this.brandsDailyList, this.globalPosts, this.userInfo);
}

class LoadMoreDataFinished extends NetworkingState {
  final ResponseResult<PostForReturn> globalPosts;
  LoadMoreDataFinished(this.globalPosts);
}

class Error extends NetworkingState {
  final String errorMessage;

  Error(this.errorMessage);
}
