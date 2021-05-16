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
                        color: Theme.of(context).textSelectionColor),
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
        //_spesification(context)
      ],
    );
  }

  Widget _productName(BuildContext context) {
    var text = "---";
    if (model != null) text = model.productName;

    return Text(text,
        style: TextStyle(
            fontSize: 15, color: Theme.of(context).textSelectionColor));
  }

  Widget _price(BuildContext context) {
    if (model == null)
      return SizedBox(
          width: 20, height: 20, child: new CircularProgressIndicator());

    var text = "---";

    if (model != null) text = "\$ ${model.currentAverage.toString()}";

    return Text(text,
        style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 30,
            color: Theme.of(context).textSelectionColor));
  }

  Widget _ratio(BuildContext context) {
    var text = "---";
    var color = Theme.of(context).textSelectionColor;
    if (model != null) {
      if (model.ratio > 0) {
        color = SharedColors.successColor;
        text = "+ ${model.ratio}";
      } else {
        color = SharedColors.failerColor;
        text = "- ${model.ratio}";
      }
    }

    return Text(text, style: TextStyle(fontSize: 12, color: color));
  }

  Widget _details(BuildContext context) {
    var catBrand = "---";
    if (model != null) catBrand = "${model.categoryName} / ${model.brandName}";

    return Container(
      padding: EdgeInsets.fromLTRB(5, 5, 5, 0),
      child: Row(
        children: [
          Text(catBrand,
              style: TextStyle(
                  fontSize: 12, color: Theme.of(context).textSelectionColor))
        ],
      ),
    );
  }

  Widget _spesification(BuildContext context) {
    return ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: model.attributes.length,
        itemBuilder: (context, index) => Column(
              children: [
                Text(model.attributes[index].attributeName),
                Text(model.attributes[index].attributeValue)
              ],
            ));
  }
}
