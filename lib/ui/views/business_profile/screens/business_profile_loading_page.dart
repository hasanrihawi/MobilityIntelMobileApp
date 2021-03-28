import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import 'business_profile_line.dart';

class BusinessProfileLoadingPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: _buildShimmer(context),
    );
  }

  _buildShimmer(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Color(0xFF3B4659),
      highlightColor: Color(0xFF606B78),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            SizedBox(
              height: 10.0,
            ),
            BusinessProfileLine(label: "", text: ""),
            BusinessProfileLine(label: "", text: ""),
            BusinessProfileLine(label: "", text: ""),
            BusinessProfileLine(label: "", text: ""),
          ],
        ),
      ),
    );
  }
}
