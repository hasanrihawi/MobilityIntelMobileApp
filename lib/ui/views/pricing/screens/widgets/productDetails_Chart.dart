import 'dart:math';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:intl/intl.dart';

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
        return Column(
          children: [
            AspectRatio(
              aspectRatio: 1.5,
              child: Padding(
                padding: const EdgeInsets.only(
                    right: 16.0, left: 20, top: 20, bottom: 30),
                child: LineChart(
                  sampleData1(result),
                  swapAnimationDuration: const Duration(milliseconds: 1000),
                ),
              ),
            ),
            // Container(
            //     height: MediaQuery.of(context).size.height / 4,
            //     child: Wrap(
            //       spacing: 0,
            //       runSpacing: 0,
            //       children: <Widget>[
            //         ChoiceChip(
            //           label: Text("1D"),
            //           selected: false,
            //           selectedColor: Theme.of(context).accentColor,
            //           onSelected: (bool selected) {
            //             // setState(() {
            //             //   _choiceIndex = selected ? index : 0;
            //             // });
            //           },
            //           backgroundColor: Theme.of(context).backgroundColor,
            //           labelStyle: TextStyle(color: Colors.white),
            //         ),
            //         ChoiceChip(
            //           label: Text("1D"),
            //           selected: false,
            //           selectedColor: Theme.of(context).accentColor,
            //           onSelected: (bool selected) {
            //             // setState(() {
            //             //   _choiceIndex = selected ? index : 0;
            //             // });
            //           },
            //           backgroundColor: Theme.of(context).backgroundColor,
            //           labelStyle: TextStyle(color: Colors.white),
            //         )
            //       ],
            //     ))
          ],
        );
      else if (state is ProductChartError)
        return Column(
          children: [
            Padding(
              padding: EdgeInsets.only(left: 10, right: 10),
              child: Container(
                padding: EdgeInsets.only(left: 20, right: 20),
                height: 200,
                color: Theme.of(context).backgroundColor.withOpacity(0.5),
                child: Center(
                  child: Text(
                      "No chart data availabe to display for selected product, please try again later!"),
                ),
              ),
            ),
          ],
        );
      else
        return Column(
          children: [
            SizedBox(height: 100),
            CircularProgressIndicator(),
            SizedBox(height: 100),
          ],
        );
    });
  }

  LineChartData sampleData1(EditionDailyForReturn result) {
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
        checkToShowHorizontalLine: (double value) {
          return value.toInt() % 5 == 0;
        },
      ),
      titlesData: FlTitlesData(
        bottomTitles: SideTitles(
          showTitles: true,
          reservedSize: 22,
          getTextStyles: (value) => TextStyle(
            color: Theme.of(context).textSelectionTheme.selectionColor,
            fontWeight: FontWeight.w100,
            fontSize: 11,
          ),
          margin: 10,
          rotateAngle: 45,
          getTitles: (value) {
            if (value.toInt() % 5 == 0) if (value.toInt() <
                result.values.length) {
              DateFormat formatter = DateFormat('yyyy-MM-dd');
              var date = DateTime.fromMillisecondsSinceEpoch(
                  result.values[value.toInt()].timeFrame * 1000);
              String formattedDate = formatter.format(date);
              return formattedDate;
            }
            return '';
          },
        ),
        leftTitles: SideTitles(
          showTitles: true,
          getTextStyles: (value) => TextStyle(
            color: Theme.of(context).textSelectionTheme.selectionColor,
            fontWeight: FontWeight.w100,
            fontSize: 14,
          ),
          getTitles: (value) {
            if (value.toInt() % 5 == 0) return value.toString();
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
            color: Theme.of(context).textSelectionTheme.selectionColor,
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
      maxX: result.values.length.toDouble(),
      maxY: result.values.map<double>((e) => e.averagePrice).reduce(max),
      minY: result.values.map<double>((e) => e.averagePrice).reduce(min),
      lineBarsData: linesBarData1(),
    );
  }

  List<LineChartBarData> linesBarData1() {
    final lineChartBarData1 = LineChartBarData(
      spots: result.values
          .asMap()
          .entries
          .map((e) => FlSpot(e.key.toDouble(), e.value.averagePrice))
          .toList(),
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
