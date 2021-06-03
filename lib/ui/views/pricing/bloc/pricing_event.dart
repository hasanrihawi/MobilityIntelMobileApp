part of 'pricing_bloc.dart';

abstract class PricingEvent extends Equatable {
  const PricingEvent();

  @override
  List<Object> get props => [];
}

class LoadScreenDataEvent extends PricingEvent {
  final int skip;
  final int take;
  final String keyword;
  LoadScreenDataEvent(this.skip, this.take, this.keyword);
}

class LoadMoreDataEvent extends PricingEvent {
  final int skip;
  final int take;
  final List<String> selectedBrands;
  final List<String> selectedCategories;
  final String keyword;
  final List<AttributeCriteria> attributeCriteria;

  LoadMoreDataEvent(this.skip, this.take, this.selectedBrands,
      this.selectedCategories, this.keyword, this.attributeCriteria);
}

class FilterDataEvent extends PricingEvent {
  final int skip;
  final int take;
  final List<String> selectedBrands;
  final List<String> selectedCategories;
  final String keyword;
  final List<AttributeCriteria> attributeCriteria;

  FilterDataEvent(this.skip, this.take, this.selectedBrands,
      this.selectedCategories, this.keyword, this.attributeCriteria);
}
