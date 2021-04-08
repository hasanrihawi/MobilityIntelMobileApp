// All the custom UI widgets like an input text box with search icon, autocomplete widgets, Error message banners,
//custom checkbox chips related utils can be present in this file and will be used thoughout the application.

import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CirculeLoading extends StatelessWidget {
  final double width;
  final double height;

  CirculeLoading(this.width, this.height);
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Shimmer.fromColors(
          baseColor: Color(0xFF3B4659),
          highlightColor: Color(0xFF606B78),
          child: Container(
            padding: EdgeInsets.only(left: 12.0),
            width: width,
            height: height,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Theme.of(context).hintColor,
            ),
          ),
        ),
      ],
    );
  }
}

class TwoTextLinesLoading extends StatelessWidget {
  TwoTextLinesLoading();
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Color(0xFF3B4659),
      highlightColor: Color(0xFF606B78),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            color: Theme.of(context).hintColor,
            height: 10.0,
            width: 90.0,
          ),
          SizedBox(
            height: 5,
          ),
          Container(
            color: Theme.of(context).hintColor,
            height: 10.0,
            width: 60.0,
          ),
        ],
      ),
    );
  }
}
