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

  int _currentIndex = 1;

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
      if (state is ProductChartLoaded || state is ProductChartLoadingMore)
        return Stack(
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: Column(
                children: <Widget>[
                  SizedBox(
                    height: 5.0,
                  ),

                  ///
                  /// Custom tab bar
                  ///
                  Expanded(
                    child: DefaultTabController(
                      length: 5,
                      initialIndex: 1,
                      child: new Scaffold(
                        backgroundColor: Colors.transparent,
                        appBar: PreferredSize(
                          preferredSize:
                              Size.fromHeight(50.0), // here the desired height
                          child: new AppBar(
                            backgroundColor: Colors.transparent,
                            elevation: 0.0,
                            centerTitle: true,
                            automaticallyImplyLeading: false,
                            title: Container(
                              decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(25.0)),
                                  border: Border.all(color: Colors.transparent),
                                  color: Theme.of(context).backgroundColor),
                              child: new TabBar(
                                indicatorColor: Color(0xFF31A1C9),
                                labelColor: Colors.white,
                                onTap: (index) {
                                  _currentIndex = index;
                                  final _productChartBloc =
                                      BlocProvider.of<ProductChartBloc>(
                                          context);
                                  _productChartBloc.add(ChartDataLoadMoreEvent(
                                      widget.referenceId,
                                      TimeFrameEnum.values[index]));
                                },
                                unselectedLabelColor: Colors.white54,
                                indicator: ShapeDecoration.fromBoxDecoration(
                                    BoxDecoration(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(25.0)),
                                        color: Color(0xFF31A1C9))),
                                tabs: [
                                  TabWidget(
                                    name: "1d",
                                  ),
                                  TabWidget(
                                    name: "5d",
                                  ),
                                  TabWidget(
                                    name: "1m",
                                  ),
                                  TabWidget(
                                    name: "6m",
                                  ),
                                  TabWidget(
                                    name: "Max",
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        ///
                        /// Body tabBar
                        ///
                        body: Column(
                          children: [
                            SizedBox(
                              height: 25.0,
                            ),
                            Container(
                              height: 300,
                              child: Padding(
                                padding: const EdgeInsets.only(
                                    right: 16.0, left: 20, top: 20, bottom: 30),
                                child: LineChart(
                                  sampleData1(result),
                                  swapAnimationDuration:
                                      const Duration(milliseconds: 400),
                                ),
                              ),
                            ),
                            Container(
                              height: 1,
                              child: new TabBarView(
                                children: [
                                  Container(),
                                  Container(),
                                  Container(),
                                  Container(),
                                  Container(),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (state is ProductChartLoadingMore)
              AspectRatio(
                  aspectRatio: 1,
                  child: Container(
                      color: Theme.of(context).backgroundColor.withOpacity(0.4),
                      child: Center(child: CircularProgressIndicator())))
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
          getTooltipItems: (value) {
            return value
                .map((e) => LineTooltipItem(
                    "${getTime(result, e.x)} \n ${e.y.toStringAsFixed(2)} \$",
                    TextStyle()))
                .toList();
          },
        ),
        touchCallback: (LineTouchResponse touchResponse) {},
        handleBuiltInTouches: true,
      ),
      gridData: FlGridData(
        show: true,
        checkToShowHorizontalLine: (double value) {
          // grid splitter lines count
          return value.toInt() % (5 + (_currentIndex * 2)) == 0;
        },
      ),
      titlesData: FlTitlesData(
        bottomTitles: SideTitles(
          showTitles: true,
          reservedSize: 10,
          getTextStyles: (value) => TextStyle(
            color: Theme.of(context).textSelectionTheme.selectionColor,
            fontWeight: FontWeight.w100,
            fontSize: 11,
          ),
          margin: 25,
          rotateAngle: 45,
          getTitles: (value) {
            // bottom datetime titles
            if (value.toInt() % (1 + (_currentIndex * 2)) ==
                0) if (value.toInt() < result.values.length) {
              DateFormat formatter = _currentIndex == 0
                  ? DateFormat('yyyy-MM-dd hh:mm')
                  : DateFormat('yyyy-MM-dd');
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
            // left prices titles
            if (value.toInt() % (5 + (_currentIndex * 2)) == 0)
              return value.toString();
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

  String getTime(EditionDailyForReturn result, double x) {
    if (x.toInt() < result.values.length) {
      DateFormat formatter = (_currentIndex == 0 || _currentIndex == 1)
          ? DateFormat('yyyy-MM-dd hh:mm')
          : DateFormat('yyyy-MM-dd');
      var date = DateTime.fromMillisecondsSinceEpoch(
          result.values[x.toInt()].timeFrame * 1000);
      String formattedDate = formatter.format(date);
      return formattedDate;
    }
    return "";
  }
}

class TabWidget extends StatelessWidget {
  final String name;
  const TabWidget({Key key, this.name}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return new Tab(
      child: Text(
        name,
        style: TextStyle(
            fontSize: 15.0,
            fontWeight: FontWeight.w500,
            color: Theme.of(context).textSelectionTheme.selectionColor),
      ),
    );
  }
}
