part of 'pricing_bloc.dart';

abstract class PricingState extends Equatable {
  const PricingState();

  @override
  List<Object> get props => [];
}

class PricingInitial extends PricingState {}

class PricingLoading extends PricingState {}

class LoadMoreDataLoading extends PricingState {}

class PricingLoadingFinished extends PricingState {
  final ResponseResult<PostForReturn> globalPosts;
  final UserSocialSummary userInfo;
  final List<BrandsDaily> brandsDailyList;
  PricingLoadingFinished(this.brandsDailyList, this.globalPosts, this.userInfo);
}

class LoadMoreDataFinished extends PricingState {
  final ResponseResult<PostForReturn> globalPosts;
  LoadMoreDataFinished(this.globalPosts);
}

class Error extends PricingState {
  final String errorMessage;

  Error(this.errorMessage);
}
