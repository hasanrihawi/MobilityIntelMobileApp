import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class HashTagSummaryLoading extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    //return _buildShimmer(context);
    return Container();
  }

  Widget _buildShimmer(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Theme.of(context).canvasColor,
      highlightColor: Theme.of(context).canvasColor.withOpacity(0.3),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            SizedBox(
              height: 10.0,
            ),
            SizedBox(
              height: 10.0,
            ),
          ],
        ),
      ),
    );
  }
}
