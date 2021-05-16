import 'package:flutter/material.dart';

class ProductDetailsChart extends StatefulWidget {
  final String referenceId;

  ProductDetailsChart(this.referenceId);

  @override
  _ProductDetailsChartState createState() => _ProductDetailsChartState();
}

class _ProductDetailsChartState extends State<ProductDetailsChart> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      child: Text(
        'Chart',
        textAlign: TextAlign.center,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
