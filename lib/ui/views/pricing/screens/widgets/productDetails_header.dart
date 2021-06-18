import 'package:MobilityIntelMobileApp/constants/app_colors.dart';
import 'package:MobilityIntelMobileApp/models/editionForReturn.dart';
import 'package:flutter/material.dart';

class ProductDetailsHeader extends StatelessWidget {
  final EditionForReturn model;

  const ProductDetailsHeader({Key key, this.model}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _buildCard(context);
  }

  Widget _buildCard(BuildContext context) {
    return Column(
      children: [
        Container(
            padding: EdgeInsets.fromLTRB(5, 5, 5, 0),
            child: Card(
              color: Theme.of(context).canvasColor,
              clipBehavior: Clip.antiAlias,
              child: Column(children: [
                AppBar(
                  leading: IconButton(
                    icon: Icon(Icons.arrow_back,
                        color: Theme.of(context)
                            .textSelectionTheme
                            .selectionColor),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  elevation: 0,
                  backgroundColor: Colors.transparent,
                  title: _productName(context),
                  centerTitle: true,
                ),
                _price(context),
                _ratio(context)
              ]),
            )),
        _details(context),
        _spesification(context)
      ],
    );
  }

  Widget _productName(BuildContext context) {
    var text = "Loading...";
    if (model != null) text = model.productName;

    return Text(text,
        style: TextStyle(
            fontSize: 15,
            color: Theme.of(context).textSelectionTheme.selectionColor));
  }

  Widget _price(BuildContext context) {
    if (model == null)
      return SizedBox(
          width: 20, height: 20, child: new CircularProgressIndicator());

    var text = "";

    if (model != null) text = "\$ ${model.currentAverage.toString()}";

    return Text(text,
        style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 30,
            color: Theme.of(context).textSelectionTheme.selectionColor));
  }

  Widget _ratio(BuildContext context) {
    var text = " ";
    var color = Theme.of(context).textSelectionTheme.selectionColor;
    if (model != null) {
      if (model.ratio > 0) {
        color = SharedColors.greenColor;
        text = "+ ${model.ratioValue} ${model.ratio}%";
      } else {
        color = SharedColors.redColor;
        text = "${model.ratioValue} ${model.ratio}%";
      }
    }

    return Text(text, style: TextStyle(fontSize: 12, color: color));
  }

  Widget _details(BuildContext context) {
    var catBrand = "";
    if (model != null) catBrand = "${model.categoryName} / ${model.brandName}";

    return Container(
      padding: EdgeInsets.fromLTRB(5, 5, 5, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(catBrand,
              style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).textSelectionTheme.selectionColor))
        ],
      ),
    );
  }

  Widget _buildChip(
      String label1, String label2, Color color, BuildContext context) {
    return Chip(
      labelPadding: EdgeInsets.all(0),
      visualDensity: VisualDensity(horizontal: 0.0, vertical: -4),
      label: Text.rich(TextSpan(children: [
        TextSpan(
          text: '$label1: ',
          style: TextStyle(
            color: Theme.of(context).textSelectionTheme.selectionColor,
            fontSize: 10,
          ),
        ),
        TextSpan(
          text: '$label2',
          style: TextStyle(
            color: Theme.of(context).textSelectionTheme.selectionColor,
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

  Widget _spesification(BuildContext context) {
    if (model != null)
      return Container(
        padding: EdgeInsets.fromLTRB(15, 10, 0, 15),
        child: Wrap(
          spacing: 5,
          runAlignment: WrapAlignment.start,
          runSpacing: 5,
          crossAxisAlignment: WrapCrossAlignment.start,
          children: List<Widget>.generate(model.attributes.length, (int index) {
            return _buildChip(
                '${model.attributes[index].attributeName}:',
                '${model.attributes[index].attributeValue}',
                Theme.of(context).accentColor.withOpacity(0.3),
                context);
          }),
        ),
      );
    else
      return Text("Loading",
          style: TextStyle(
              fontSize: 12,
              color: Theme.of(context).textSelectionTheme.selectionColor));
  }
}
