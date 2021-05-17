import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'product_chart_event.dart';
part 'product_chart_state.dart';

class ProductChartBloc extends Bloc<ProductChartEvent, ProductChartState> {
  final String referenceId;

  ProductChartBloc(this.referenceId) : super(ProductChartInitial());

  @override
  Stream<ProductChartState> mapEventToState(
    ProductChartEvent event,
  ) async* {
    // TODO: implement mapEventToState
  }
}
