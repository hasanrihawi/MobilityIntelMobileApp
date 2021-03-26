import 'package:MobilityIntelMobileApp/models/business.dart';
import 'package:MobilityIntelMobileApp/ui/views/business_profile/screens/business_profile_line.dart';
import 'package:MobilityIntelMobileApp/ui/views/business_profile/screens/waveBody.dart';
import 'package:flutter/material.dart';

class BusinessProfileFormPage extends StatelessWidget {
  final Business model;

  const BusinessProfileFormPage(this.model);
  @override
  Widget build(BuildContext context) {
    var widgets = <Widget>[];

    if (model.website != null && model.website.isNotEmpty)
      widgets.add(BusinessProfileLine(
        label: "Website",
        text: model.website,
      ));

    if (model.einOrVatNumber != null && model.einOrVatNumber.isNotEmpty)
      widgets.add(BusinessProfileLine(
        label: "EIN/Vat Number",
        text: model.einOrVatNumber,
      ));

    if (model.ownershipType != null && model.ownershipType.isNotEmpty)
      widgets.add(BusinessProfileLine(
        label: "Ownership Type",
        text: model.frindlyOwnershipType,
      ));

    if (model.yearEstablish != null && model.yearEstablish > 0)
      widgets.add(BusinessProfileLine(
        label: "Established Year",
        text: model.yearEstablish.toString(),
      ));

    if (model.businessField != null && model.businessField.isNotEmpty)
      widgets.add(BusinessProfileLine(
        label: "Business Field",
        text: model.businessField,
      ));

    if (model.country != null && model.country.isNotEmpty)
      widgets.add(BusinessProfileLine(
        label: "Country",
        text: model.country,
      ));

    if (model.state != null && model.state.isNotEmpty)
      widgets.add(BusinessProfileLine(
        label: "State",
        text: model.state,
      ));

    if (model.city != null && model.city.isNotEmpty)
      widgets.add(BusinessProfileLine(
        label: "City",
        text: model.city,
      ));

    if (model.zip != null && model.zip.isNotEmpty)
      widgets.add(BusinessProfileLine(
        label: "Zip",
        text: model.zip,
      ));

    if (model.address != null && model.address.isNotEmpty)
      widgets.add(BusinessProfileLine(
        label: "Address",
        text: model.address,
      ));

    widgets.add(SizedBox(
      height: 30,
    ));

    return Container(
      child: Column(
        children: [
          _header(context),
          Expanded(child: ListView(children: widgets)),
        ],
      ),
    );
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
                title: model.name,
                size: size,
                xOffset: 0,
                yOffset: 0,
                color: Colors.red),
            Opacity(
              opacity: 0.9,
              child: waveBody(
                title: model.name,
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
