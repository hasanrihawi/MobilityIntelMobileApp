import 'package:MobilityIntelMobileApp/models/editionDailyForReturn.dart';
import 'package:MobilityIntelMobileApp/ui/views/pricing/bloc/product_chart_bloc/product_chart_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class ProductDetailsChart extends StatefulWidget {
  final String referenceId;

  ProductDetailsChart(this.referenceId);

  @override
  _ProductDetailsChartState createState() => _ProductDetailsChartState();
}

class _ProductDetailsChartState extends State<ProductDetailsChart> {
  EditionDailyForReturn result;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProductChartBloc, ProductChartState>(
        listener: (context, state) {
      EasyLoading.dismiss();
      if (state is ProductChartLoaded) {
        result = state.results[0];
      } else if (state is ProductChartError) {
        EasyLoading.showError(state.errorMessage,
            duration: Duration(seconds: 5));
      }
    }, builder: (context, state) {
      if (state is ProductChartLoaded)
        return AspectRatio(
          aspectRatio: 1.5,
          child: Padding(
            padding: const EdgeInsets.only(right: 16.0, left: 0),
            child: LineChart(
              sampleData1(),
              swapAnimationDuration: const Duration(milliseconds: 1000),
            ),
          ),
        );
      else
        return Container();
    });
  }

  LineChartData sampleData1() {
    return LineChartData(
      lineTouchData: LineTouchData(
        touchTooltipData: LineTouchTooltipData(
          tooltipBgColor: Colors.blueGrey.withOpacity(0.8),
        ),
        touchCallback: (LineTouchResponse touchResponse) {},
        handleBuiltInTouches: true,
      ),
      gridData: FlGridData(
        show: true,
      ),
      titlesData: FlTitlesData(
        bottomTitles: SideTitles(
          showTitles: true,
          reservedSize: 22,
          getTextStyles: (value) => TextStyle(
            color: Theme.of(context).textSelectionColor,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
          margin: 10,
          getTitles: (value) {
            switch (value.toInt()) {
              case 2:
                return 'SEPT';
              case 7:
                return 'OCT';
              case 12:
                return 'DEC';
            }
            return '';
          },
        ),
        leftTitles: SideTitles(
          showTitles: true,
          getTextStyles: (value) => TextStyle(
            color: Theme.of(context).textSelectionColor,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
          getTitles: (value) {
            switch (value.toInt()) {
              case 1:
                return '1m';
              case 2:
                return '2m';
              case 3:
                return '3m';
              case 4:
                return '4m';
            }
            return '';
          },
          margin: 8,
          reservedSize: 30,
        ),
      ),
      borderData: FlBorderData(
        show: true,
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).textSelectionColor,
            width: 1,
          ),
          left: BorderSide(
            color: Colors.transparent,
          ),
          right: BorderSide(
            color: Colors.transparent,
          ),
          top: BorderSide(
            color: Colors.transparent,
          ),
        ),
      ),
      minX: 0,
      maxX: 14,
      maxY: 6,
      minY: 0,
      lineBarsData: linesBarData1(),
    );
  }

  List<LineChartBarData> linesBarData1() {
    final lineChartBarData1 = LineChartBarData(
      spots: [
        FlSpot(1, 1),
        FlSpot(3, 1.5),
        FlSpot(5, 1.4),
        FlSpot(7, 3.4),
        FlSpot(10, 2),
        FlSpot(12, 2.2),
        FlSpot(13, 4),
      ],
      isCurved: true,
      colors: [
        Theme.of(context).accentColor,
      ],
      barWidth: 2,
      isStrokeCapRound: true,
      dotData: FlDotData(
        show: true,
      ),
      belowBarData: BarAreaData(
          show: true,
          colors: <Color>[Theme.of(context).accentColor.withOpacity(0.1)]),
    );

    return [
      lineChartBarData1,
    ];
  }
}
