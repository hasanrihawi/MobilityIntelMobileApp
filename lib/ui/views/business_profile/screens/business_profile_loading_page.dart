import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import 'business_profile_line.dart';

class BusinessProfileLoadingPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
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
            Padding(
              padding: const EdgeInsets.only(left: 5, right: 5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 20.0,
                  ),
                  Container(
                    decoration: BoxDecoration(
                        color: Theme.of(context).canvasColor,
                        borderRadius: BorderRadius.all(Radius.circular(10.0))),
                    height: 230.0,
                  ),
                ],
              ),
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
