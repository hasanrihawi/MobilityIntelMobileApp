import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/config/routes/routes_config.dart';
import 'package:MobilityIntelMobileApp/models/editionForReturn.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class EditionCard extends StatefulWidget {
  final EditionForReturn item;

  const EditionCard(this.item);

  @override
  _EditionCardState createState() => _EditionCardState();
}

class _EditionCardState extends State<EditionCard> {
  bool loading = false;
  bool isDeleted = false;
  bool isDeleting = false;

  @override
  Widget build(BuildContext context) {
    return _buildBody(context);
  }

  Widget _buildBody(BuildContext context) {
    if (isDeleted) {
      return Container();
    } else
      return Slidable(
        actionPane: SlidableDrawerActionPane(),
        actionExtentRatio: 0.25,
        child: Card(
          elevation: 5,
          margin: EdgeInsets.fromLTRB(5, 5, 5, 5),
          child: ListTile(
            tileColor: Theme.of(context).cardColor,
            isThreeLine: true,
            title: Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                widget.item.productName,
                style: TextStyle(
                    color: Theme.of(context).textSelectionColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 20),
              ),
            ),
            trailing: Column(
              children: [
                Text(
                  "Price",
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).accentColor),
                ),
                Text(
                  '\$' + widget.item.currentAverage.toString(),
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                ),
                // InkWell(
                //     child: Icon(
                //       Icons.star,
                //       color: SharedColors.yellowColor,
                //       size: 30,
                //     ),
                //     onTap: () {}),
              ],
            ),
            subtitle: Container(
              padding: EdgeInsets.fromLTRB(0, 10, 0, 15),
              child: Wrap(
                spacing: 5,
                runAlignment: WrapAlignment.start,
                runSpacing: 5,
                crossAxisAlignment: WrapCrossAlignment.start,
                children: List<Widget>.generate(widget.item.attributes.length,
                    (int index) {
                  return _buildChip(
                      widget.item.attributes[index].attributeName,
                      widget.item.attributes[index].attributeValue,
                      Theme.of(context).accentColor.withOpacity(0.3));
                }),
              ),
            ),
          ),
        ),
        secondaryActions: <Widget>[
          Container(
            padding: EdgeInsets.fromLTRB(5, 5, 0, 5),
            child: IconSlideAction(
              caption: 'Details',
              color: Theme.of(context).backgroundColor.withOpacity(0.3),
              icon: Icons.info,
              onTap: () {
                Application.router.navigateTo(
                    context,
                    Routes.productDetails
                        .replaceFirst(":referenceId", widget.item.referenceId));
              },
            ),
          ),
          Container(
            padding: EdgeInsets.fromLTRB(5, 5, 0, 5),
            child: IconSlideAction(
              caption: 'Add to watch List',
              color: Theme.of(context).backgroundColor.withOpacity(0.3),
              icon: Icons.add,
              onTap: () {
                _addToWatchList();
              },
            ),
          ),
          Container(
            padding: EdgeInsets.fromLTRB(5, 5, 0, 5),
            child: IconSlideAction(
              caption: 'Remove from watch List',
              color: Theme.of(context).backgroundColor.withOpacity(0.3),
              icon: Icons.remove,
              onTap: () {
                _addToWatchList();
              },
            ),
          )
        ],
      );
  }

  _addToWatchList() {}
  _removeFromWatchList() {}

  Widget _buildChip(String label1, String label2, Color color) {
    return Chip(
      labelPadding: EdgeInsets.all(0),
      visualDensity: VisualDensity(horizontal: 0.0, vertical: -4),
      label: Text.rich(TextSpan(children: [
        TextSpan(
          text: '$label1: ',
          style: TextStyle(
            color: Theme.of(context).textSelectionColor,
            fontSize: 10,
          ),
        ),
        TextSpan(
          text: '$label2',
          style: TextStyle(
            color: Theme.of(context).textSelectionColor,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ])),
      backgroundColor: color,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      elevation: 2.0,
      shadowColor: Colors.grey[60],
    );
  }
}
