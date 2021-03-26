import 'package:flutter/material.dart';

import 'waveBody.dart';

class BusinessProfileNotFoundPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
        child: Column(
      children: [_header(context)],
    ));
  }

  _header(BuildContext context) {
    Size size = Size(MediaQuery.of(context).size.width, 200.0);
    return Column(
      children: <Widget>[
        Stack(
          children: <Widget>[
            ///
            /// Create wave header
            ///
            waveBody(
                title: "Not Found",
                size: size,
                xOffset: 0,
                yOffset: 0,
                color: Colors.red),
            Opacity(
              opacity: 0.9,
              child: waveBody(
                title: "Not Found",
                size: size,
                xOffset: 60,
                yOffset: 10,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
