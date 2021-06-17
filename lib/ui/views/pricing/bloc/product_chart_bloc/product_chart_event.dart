part of 'product_chart_bloc.dart';

abstract class ProductChartEvent extends Equatable {
  const ProductChartEvent();

  @override
  List<Object> get props => [];
}

class ChartDataLoadEvent extends ProductChartEvent {
  final String referenceId;
  final DailyTimeFrameEnum dailyTimeFrameEnum;
  ChartDataLoadEvent(this.referenceId, this.dailyTimeFrameEnum);
}
