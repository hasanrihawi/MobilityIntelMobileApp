import 'package:MobilityIntelMobileApp/constants/app_colors.dart';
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
                widget.item.name,
                style: TextStyle(
                    color: Theme.of(context).textSelectionColor,
                    fontWeight: FontWeight.w400,
                    fontSize: 16),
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
                InkWell(
                    child: Icon(
                      Icons.star,
                      color: SharedColors.yellowColor,
                      size: 30,
                    ),
                    onTap: () {}),
              ],
            ),
            subtitle: Container(
              padding: EdgeInsets.fromLTRB(0, 10, 50, 15),
              child: Wrap(
                spacing: 5,
                runAlignment: WrapAlignment.start,
                runSpacing: 5,
                crossAxisAlignment: WrapCrossAlignment.start,
                children: <Widget>[
                  _buildChip('Capacity: 64GB',
                      Theme.of(context).accentColor.withOpacity(0.4)),
                  _buildChip('CPU Generation: 1st',
                      Theme.of(context).accentColor.withOpacity(0.4)),
                  _buildChip('Graphic Memory: 256MB',
                      Theme.of(context).accentColor.withOpacity(0.4)),
                  _buildChip('Memory: 8GB',
                      Theme.of(context).accentColor.withOpacity(0.4)),
                ],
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
              onTap: () => {},
            ),
          ),
          // Container(
          //   padding: EdgeInsets.fromLTRB(5, 5, 5, 5),
          //   child: IconSlideAction(
          //     caption: 'Delete',
          //     color: Theme.of(context)
          //         .backgroundColor
          //         .withOpacity(0.3),
          //     icon: Icons.delete,
          //     onTap: () => {},
          //   ),
          // ),
        ],
      );
  }

  Widget _buildChip(String label, Color color) {
    return Chip(
      labelPadding: EdgeInsets.all(0),
      visualDensity: VisualDensity(horizontal: 0.0, vertical: -4),
      label: Text(
        label,
        style: TextStyle(
          color: Colors.white,
          fontSize: 11,
        ),
      ),
      backgroundColor: color,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      elevation: 2.0,
      shadowColor: Colors.grey[60],
    );
  }
}
