import 'package:MobilityIntelMobileApp/models/editionForReturn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ProductDetailsFooter extends StatelessWidget {
  final EditionForReturn model;

  const ProductDetailsFooter({Key key, this.model}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(children: [_gradePrice(context), _statistics(context)]);
  }

  Widget _gradePrice(BuildContext context) {
    final lableStyle = TextStyle(fontSize: 17, fontWeight: FontWeight.bold);
    final valueStyle = TextStyle(fontSize: 20, fontWeight: FontWeight.bold);
    var gradeB = "";
    var gradeC = "";
    var gradeD = "";

    if (model != null && model.gradeAverage != null) {
      gradeB = "\$ " + model.gradeAverage[0];
      gradeC = "\$ " + model.gradeAverage[1];
      gradeD = "\$ " + model.gradeAverage[2];
    }

    return Container(
        padding: EdgeInsets.fromLTRB(20, 10, 20, 10),
        child: Column(
          children: [
            Row(
              children: [
                Text("Grade Price",
                    style:
                        TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
              ],
            ),
            SizedBox(
              height: 25,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                            width: 110,
                            height: 110,
                            child:
                                SvgPicture.asset("assets/images/grade_b.svg")),
                        Center(child: Text(gradeB, style: valueStyle))
                      ],
                    ),
                    Text(
                      "B",
                      style: lableStyle,
                    )
                  ],
                ),
                Column(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                            width: 90,
                            height: 110,
                            child:
                                SvgPicture.asset("assets/images/grade_c.svg")),
                        Center(child: Text(gradeC, style: valueStyle))
                      ],
                    ),
                    Text(
                      "C",
                      style: lableStyle,
                    )
                  ],
                ),
                Column(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                            width: 90,
                            height: 110,
                            child:
                                SvgPicture.asset("assets/images/grade_d.svg")),
                        Center(child: Text(gradeD, style: valueStyle))
                      ],
                    ),
                    Text(
                      "D",
                      style: lableStyle,
                    )
                  ],
                )
              ],
            )
          ],
        ));
  }

  Widget _statistics(BuildContext context) {
    final lableStyle = TextStyle(
        fontSize: 16, color: Colors.white70, fontWeight: FontWeight.bold);

    final valueStyle = TextStyle(fontSize: 20, fontWeight: FontWeight.bold);
    final double pading = 15;
    final double width = MediaQuery.of(context).size.width / 2.4;

    var highestValue = "";
    var lowestValue = "";
    var openValue = "";
    var closeValue = "";

    if (model != null) {
      highestValue = "\$ ${model.highest}";
      lowestValue = "\$ ${model.lowest}";
      openValue = "\$ ${model.open}";
      closeValue = "\$ ${model.close}";
    }

    return Container(
        padding: EdgeInsets.fromLTRB(20, 10, 20, 10),
        child: Row(
          children: [
            Expanded(
              child: Container(
                padding: EdgeInsets.fromLTRB(pading, pading, pading, pading),
                color: Theme.of(context).primaryColor,
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "Highest:",
                          style: lableStyle,
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Lowest:",
                          style: lableStyle,
                        ),
                      ],
                    ),
                    SizedBox(width: 10),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          highestValue,
                          style: valueStyle,
                        ),
                        SizedBox(height: 10),
                        Text(
                          lowestValue,
                          style: valueStyle,
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: Container(
                padding: EdgeInsets.fromLTRB(pading, pading, pading, pading),
                color: Theme.of(context).primaryColor,
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "Open:",
                          style: lableStyle,
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Close:",
                          style: lableStyle,
                        ),
                      ],
                    ),
                    SizedBox(width: 10),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          openValue,
                          style: valueStyle,
                        ),
                        SizedBox(height: 10),
                        Text(
                          closeValue,
                          style: valueStyle,
                        )
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        ));
  }
}
