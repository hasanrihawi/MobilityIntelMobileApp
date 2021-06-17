import 'dart:async';

import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'product_chart_event.dart';
part 'product_chart_state.dart';

class ProductChartBloc extends Bloc<ProductChartEvent, ProductChartState> {
  ProductChartBloc() : super(ProductChartInitial());

  @override
  Stream<ProductChartState> mapEventToState(
    ProductChartEvent event,
  ) async* {
    if (event is ChartDataLoadEvent) {
      try {
        yield ProductChartLoading();

        var result = await RestApiService()
            .getEditionsChart(event.referenceId, event.dailyTimeFrameEnum);
        if (result == null || result.length == 0)
          yield ProductChartError(ErrorConstants.defaultError);
        yield ProductChartLoaded(results: result);
      } catch (e) {
        yield ProductChartError(ErrorConstants.defaultError);
      }
    } else if (event is ChartDataLoadMoreEvent) {
      try {
        yield ProductChartLoadingMore();

        var result = await RestApiService()
            .getEditionsChart(event.referenceId, event.dailyTimeFrameEnum);
        if (result == null || result.length == 0)
          yield ProductChartError(ErrorConstants.defaultError);
        yield ProductChartLoaded(results: result);
      } catch (e) {
        yield ProductChartError(ErrorConstants.defaultError);
      }
    }
  }
}
