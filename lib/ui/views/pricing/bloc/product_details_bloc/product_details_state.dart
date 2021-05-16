part of 'product_details_bloc.dart';

abstract class ProductDetailsState extends Equatable {
  const ProductDetailsState();

  @override
  List<Object> get props => [];
}

class ProductDetailsInitial extends ProductDetailsState {}

class ProductDetailsLoaded extends ProductDetailsState {
  final EditionForReturn model;
  ProductDetailsLoaded(this.model);
}

class ProductDetailsLoading extends ProductDetailsState {}

class HashTagError extends ProductDetailsState {
  final String errorMessage;

  HashTagError(this.errorMessage) : super();
}
