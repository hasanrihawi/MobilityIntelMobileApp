import 'package:MobilityIntelMobileApp/constants/app_colors.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/hash_tag_bloc/hash_tag_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/shared/widgets/editionCard/editionCard.dart';
import 'package:MobilityIntelMobileApp/utils/ui/ui_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HashTagSummaryCard extends StatelessWidget {
  final HashTagSummary model;
  final isLoading;
  const HashTagSummaryCard({Key key, this.model, this.isLoading})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _buildCard(context);
  }

  Widget _buildCard(BuildContext context) {
    return Container(
        padding: EdgeInsets.fromLTRB(5, 5, 5, 0),
        child: Card(
          color: Theme.of(context).canvasColor,
          clipBehavior: Clip.antiAlias,
          child: Column(children: [
            AppBar(
              leading: IconButton(
                icon: Icon(Icons.arrow_back,
                    color: Theme.of(context).textSelectionTheme.selectionColor),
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
                      children: _hasTagInfo(context),
                    ),
                  ),
                  Expanded(
                    flex: 5,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: _buildCircularInfos(context),
                    ),
                  )
                ],
              ),
            )
          ]),
        ));
  }

  List<Widget> _buildCircularInfos(BuildContext context) {
    List<Widget> widgets = [];
    if (isLoading) {
      widgets.add(CirculeLoading(50, 50));
      widgets.add(CirculeLoading(50, 50));
      widgets.add(CirculeLoading(50, 50));
    } else {
      widgets.add(CircularInfoCard(
        child: _follow(context),
      ));

      widgets.add(CircularInfoCard(
        child: _followers(context, model.interestedCount),
      ));
      if (model.editions != null && model.editions.length > 0)
        widgets.add(CircularInfoCard(
          child: _details(context),
        ));
      else
        widgets.add(SizedBox(width: 50, height: 50));
    }

    return widgets;
  }

  List<Widget> _hasTagInfo(BuildContext context) {
    List<Widget> widgets = [];

    widgets.add(Text("${model.name}",
        style: TextStyle(
            fontSize: 22,
            color: Theme.of(context).textSelectionTheme.selectionColor)));
    if (isLoading) {
      widgets.add(
          SizedBox(width: 25, height: 25, child: CircularProgressIndicator()));
    } else {
      if (model.editionCount > 0) {
        widgets.add(Row(
          children: [
            Text(
              "\$ ${model.minPrice.toString()}",
              style: TextStyle(
                  color: Theme.of(context).textTheme.bodyText1.color,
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
                    color: Theme.of(context).textTheme.bodyText1.color,
                    fontSize: 20,
                    fontWeight: FontWeight.w900)),
          ],
        ));

        if (model.editionCount > 1)
          widgets.add(Text(
              "${model.editionCount} different specifications\r\n for this product",
              style: TextStyle(
                  color: Theme.of(context).accentColor,
                  fontWeight: FontWeight.w500,
                  fontSize: 12)));
      }
    }
    return widgets;
  }

  Widget _details(BuildContext context) {
    return InkWell(
      onTap: () {
        if (model.editions != null)
          showModalBottomSheet(
              context: context,
              enableDrag: false,
              builder: (context) {
                return EditionListBottomSheet(model: model);
              });
      },
      child: Icon(
        Icons.search,
        color: Theme.of(context).accentColor,
      ),
    );
  }

  Widget _followers(BuildContext context, int count) {
    return Container(
      alignment: Alignment.bottomCenter,
      child: Column(
        children: [
          Text(
            "$count",
            style: TextStyle(
                color: SharedColors.successColor,
                fontWeight: FontWeight.w900,
                fontSize: 15),
          ),
          Text(
            "Followers",
            textAlign: TextAlign.center,
            style: TextStyle(
                color: Theme.of(context).textSelectionTheme.selectionColor,
                fontWeight: FontWeight.w300,
                fontSize: 9),
          ),
        ],
      ),
    );
  }

  Widget _follow(BuildContext context) {
    Widget widget;
    double fontSize = 11;

    if (model.isFollowing) {
      fontSize = 11;
      widget = Icon(
        Icons.check,
        color: SharedColors.successColor,
        size: 30,
      );
    } else {
      fontSize = 11;
      widget = Text(
        "Follow",
        style: TextStyle(
            color: SharedColors.successColor,
            fontWeight: FontWeight.w900,
            fontSize: fontSize),
      );
    }

    return InkWell(
      onTap: () => _interactiveFollow(context),
      child: Container(
        alignment: Alignment.center,
        child: widget,
      ),
    );
  }

  _interactiveFollow(BuildContext context) {
    final bloc = BlocProvider.of<HashTagBloc>(context);

    if (model.isFollowing) {
      bloc.add(UnfollowHashTag(model.name));
    } else {
      bloc.add(FollowHashTag(model.name));
    }
  }
}

class EditionListBottomSheet extends StatelessWidget {
  final HashTagSummary model;

  const EditionListBottomSheet({Key key, this.model}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final lableStyle = TextStyle(fontSize: 19, fontWeight: FontWeight.bold);
    return ListView(children: [
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(
          "Editions",
          style: lableStyle,
        ),
      ),
      ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: model?.editions?.length,
        itemBuilder: (context, index) {
          return EditionCard(
              item: model?.editions[index],
              parent: editionCardContainer.hashTag);
        },
      )
    ]);
  }
}

class CircularInfoCard extends StatelessWidget {
  final Widget child;
  CircularInfoCard({this.child});

  @override
  Widget build(BuildContext context) {
    // double _width = MediaQuery.of(context).size.width;
    return Container(
      width: 50,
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
    );
  }
}
