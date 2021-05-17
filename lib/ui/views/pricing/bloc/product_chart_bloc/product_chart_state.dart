part of 'product_chart_bloc.dart';

abstract class ProductChartState extends Equatable {
  const ProductChartState();
  
  @override
  List<Object> get props => [];
}

class ProductChartInitial extends ProductChartState {}
