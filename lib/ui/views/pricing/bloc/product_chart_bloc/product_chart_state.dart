part of 'product_chart_bloc.dart';

abstract class ProductChartState extends Equatable {
  const ProductChartState();

  @override
  List<Object> get props => [];
}

class ProductChartInitial extends ProductChartState {}

class ProductChartLoading extends ProductChartState {}

class ProductChartLoadingMore extends ProductChartState {}

class ProductChartLoaded extends ProductChartState {
  final List<EditionDailyForReturn> results;
  ProductChartLoaded({this.results});
}

class ProductChartError extends ProductChartState {
  final String errorMessage;

  ProductChartError(this.errorMessage) : super();
}
