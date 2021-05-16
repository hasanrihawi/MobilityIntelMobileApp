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
  final ResponseResult<Brand> brands;
  final ResponseResult<Category> categories;
  PricingLoadingFinished(this.editions, this.brands, this.categories);
}

class LoadMoreDataFinished extends PricingState {
  final ResponseResult<EditionForReturn> editions;
  LoadMoreDataFinished(this.editions);
}

class FilterDataLoading extends PricingState {}

class FilterDataFinished extends PricingState {
  final ResponseResult<EditionForReturn> editions;
  FilterDataFinished(this.editions);
}

class Error extends PricingState {
  final String errorMessage;

  Error(this.errorMessage);
}
