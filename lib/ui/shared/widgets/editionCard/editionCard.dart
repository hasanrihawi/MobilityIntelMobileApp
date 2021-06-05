import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/config/routes/routes_config.dart';
import 'package:MobilityIntelMobileApp/constants/app_colors.dart';
import 'package:MobilityIntelMobileApp/models/editionForReturn.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/post_bloc/post_bloc.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import 'bloc/editioncard_bloc.dart';

class EditionCard extends StatefulWidget {
  final EditionForReturn item;
  final editionCardContainer parent;
  const EditionCard({this.item, this.parent});

  @override
  _EditionCardState createState() => _EditionCardState();
}

class _EditionCardState extends State<EditionCard> {
  bool loading = false;
  bool isDeleted = false;
  bool isDeleting = false;
  EditioncardBloc bloc;
  Animation<double> _rotationAnimation;

  SlidableController slidableController;
  void handleSlideAnimationChanged(Animation<double> slideAnimation) {
    var slid = Slidable.of(context);

    setState(() {
      _rotationAnimation = slideAnimation;
    });
  }

  handleSlideIsOpenChanged(bool isOpen) {}

  @override
  void initState() {
    bloc = EditioncardBloc();
    super.initState();

    slidableController = SlidableController(
      onSlideAnimationChanged: handleSlideAnimationChanged,
      onSlideIsOpenChanged: handleSlideIsOpenChanged,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => bloc,
        child: BlocConsumer<EditioncardBloc, EditioncardState>(
          listener: (context, state) {
            // TODO: implement listener
          },
          builder: (context, state) {
            return _buildBody(context);
          },
        ));
  }

  Widget _buildBody(BuildContext context) {
    if (widget.parent == editionCardContainer.watchList &&
        !widget.item.isExistInWatchList) {
      return Container(
          child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Text("This product has been removed. "),
            GestureDetector(
                child: Text("Undo", style: TextStyle(color: Colors.blue)),
                onTap: () {
                  _addToWatchList();
                })
          ],
        ),
      ));
    } else
      return Slidable(
        actionPane: SlidableDrawerActionPane(),
        controller: slidableController,
        actionExtentRatio: 0.25,
        child: NewCard(item: widget.item),
        secondaryActions: <Widget>[
          Container(
            padding: EdgeInsets.fromLTRB(5, 5, 0, 5),
            child: IconSlideAction(
              caption: 'Details',
              color: Theme.of(context).backgroundColor.withOpacity(0.3),
              icon: Icons.info,
              onTap: () {
                var slid = Slidable.of(context);
                Application.router.navigateTo(
                    context,
                    Routes.productDetails
                        .replaceFirst(":referenceId", widget.item.referenceId));
              },
            ),
          ),
          if (!widget.item.isExistInWatchList)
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
            )
          else
            Container(
              padding: EdgeInsets.fromLTRB(5, 5, 0, 5),
              child: IconSlideAction(
                caption: 'Remove from watch List',
                color: Theme.of(context).backgroundColor.withOpacity(0.3),
                icon: Icons.remove,
                onTap: () {
                  _removeFromWatchList();
                },
              ),
            )
        ],
      );
  }

  _addToWatchList() {
    //final bloc = BlocProvider.of<EditioncardBloc>(context);
    var event = AddToWatchList(widget.item.referenceId);
    bloc.add(event);
    setState(() {
      widget.item.isExistInWatchList = true;
    });
  }

  _removeFromWatchList() {
    //final bloc = BlocProvider.of<EditioncardBloc>(context);
    var event = RemoveFromWatchList(widget.item.referenceId);
    bloc.add(event);
    setState(() {
      widget.item.isExistInWatchList = false;
    });
  }
}

class NewCard extends StatefulWidget {
  final EditionForReturn item;

  const NewCard({Key key, this.item}) : super(key: key);
  @override
  _NewCardState createState() => _NewCardState();
}

class _NewCardState extends State<NewCard> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // var slid = Slidable.of(context);
    // slid.open();
    // Future.delayed(Duration(seconds: 4), () {
    //   setState(() {});
    // });
    return Card(
      elevation: 5,
      margin: EdgeInsets.fromLTRB(5, 5, 5, 5),
      child: ListTile(
        onTap: () {
          var slid = Slidable.of(context);
          slid.open(actionType: SlideActionType.secondary);
        },
        tileColor: Theme.of(context).cardColor,
        isThreeLine: true,
        title: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            widget.item.productName,
            style: TextStyle(
                color: Theme.of(context).textSelectionColor,
                fontWeight: FontWeight.w600,
                fontSize: 20),
          ),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Text(
            //   "Price",
            //   style: TextStyle(
            //       fontSize: 12,
            //       fontWeight: FontWeight.w600,
            //       color: Theme.of(context).accentColor),
            // ),
            Text(
              '\$' + widget.item.currentAverage.toString(),
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),
            if (widget.item.isExistInWatchList)
              Icon(
                Icons.star,
                color: SharedColors.yellowColor,
              ),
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
    );
  }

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

enum editionCardContainer { pricing, watchList, hashTag }
