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
  final ResponseResult<EditionForReturn> editions;
  PricingLoadingFinished(this.editions);
}

class LoadMoreDataFinished extends PricingState {
  final ResponseResult<EditionForReturn> editions;
  LoadMoreDataFinished(this.editions);
}

class Error extends PricingState {
  final String errorMessage;

  Error(this.errorMessage);
}
