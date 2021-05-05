import 'package:MobilityIntelMobileApp/constants/app_colors.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:flutter/material.dart';

class HashTagSummaryCard extends StatelessWidget {
  final HashTagSummary model;

  const HashTagSummaryCard({Key key, this.model}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _buildCard(context);
  }

  Widget _buildCard(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Container(
        padding: EdgeInsets.fromLTRB(5, 5, 5, 0),
        child: Card(
          color: Theme.of(context).canvasColor,
          clipBehavior: Clip.antiAlias,
          child: Column(children: [
            AppBar(
              leading: IconButton(
                icon: Icon(Icons.arrow_back,
                    color: Theme.of(context).textSelectionColor),
                onPressed: () => Navigator.of(context).pop(),
              ),
              elevation: 0,
              backgroundColor: Colors.transparent,
            ),
            Padding(
              padding: const EdgeInsets.only(right: 5, left: 20, bottom: 10),
              child: Row(
                children: [
                  Expanded(
                    flex: 7,
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("${model.name}",
                              style: TextStyle(
                                  fontSize: 22,
                                  color: Theme.of(context).textSelectionColor)),
                          Row(
                            children: [
                              Text(
                                "\$ ${model.minPrice.toString()}",
                                style: TextStyle(
                                    color: Theme.of(context)
                                        .textTheme
                                        .bodyText1
                                        .color,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w900),
                              ),
                              SizedBox(height: 2),
                              Text(" - ",
                                  style: TextStyle(
                                      color: Theme.of(context).accentColor,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w900)),
                              Text("\$ ${model.maxPrice.toString()}",
                                  style: TextStyle(
                                      color: Theme.of(context)
                                          .textTheme
                                          .bodyText1
                                          .color,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w900)),
                            ],
                          ),
                          Text(
                              "${model.editionCount} different specifications\r\n for this product",
                              style: TextStyle(
                                  color: Theme.of(context).accentColor,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12)),
                        ]),
                  ),
                  Expanded(
                    flex: 5,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        CircularInfoCard(
                          child: _follow(context),
                        ),
                        CircularInfoCard(
                          child: _followers(context, model.interestedCount),
                        ),
                        CircularInfoCard(child: _details(context)),
                      ],
                    ),
                  )
                ],
              ),
            )
          ]),
        ));
  }
}

Widget _details(BuildContext context) {
  return Icon(
    Icons.search,
    color: Theme.of(context).accentColor,
  );
}

Widget _followers(BuildContext context, int count) {
  return Column(
    children: [
      SizedBox(
        height: 5,
      ),
      Container(
        child: Text(
          "$count",
          style: TextStyle(
              color: SharedColors.successColor,
              fontWeight: FontWeight.w900,
              fontSize: 15),
        ),
      ),
      Container(
        width: 70,
        child: Text(
          "Followers",
          textAlign: TextAlign.center,
          style: TextStyle(
              color: Theme.of(context).textSelectionColor,
              fontWeight: FontWeight.w300,
              fontSize: 9),
        ),
      ),
    ],
  );
}

Widget _follow(BuildContext context) {
  return Column(
    children: [
      SizedBox(
        height: 14,
      ),
      Container(
        child: Text(
          "Follow",
          style: TextStyle(
              color: SharedColors.successColor,
              fontWeight: FontWeight.w900,
              fontSize: 12),
        ),
      )
    ],
  );
}

class CircularInfoCard extends StatelessWidget {
  final Widget child;
  CircularInfoCard({this.child});

  @override
  Widget build(BuildContext context) {
    // double _width = MediaQuery.of(context).size.width;
    return Container(
      width: 50,
      child: InkWell(
        onTap: () {},
        child: Column(
          children: [
            Center(
              child: Container(
                  height: 50.0,
                  width: 50.0,
                  decoration: BoxDecoration(
                      color: Theme.of(context).canvasColor,
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: Theme.of(context).accentColor, width: 1),
                      boxShadow: [
                        BoxShadow(
                            color: Theme.of(context)
                                .scaffoldBackgroundColor
                                .withOpacity(0.15),
                            blurRadius: 1.0,
                            spreadRadius: 1.0,
                            offset: Offset(0.1, 1.0))
                      ]),
                  child: child),
            ),
          ],
        ),
      ),
    );
  }
}
