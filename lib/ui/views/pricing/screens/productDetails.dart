import 'package:MobilityIntelMobileApp/models/editionForReturn.dart';
import 'package:MobilityIntelMobileApp/ui/views/pricing/bloc/product_details_bloc/product_details_bloc.dart';
import 'package:flutter/material.dart';

class ProductDetails extends StatefulWidget {
  final String referenceId;

  ProductDetails(this.referenceId);

  @override
  ProductDetailsState createState() => ProductDetailsState();
}

class ProductDetailsState extends State<ProductDetails> {
  EditionForReturn model;
  ProductDetailsBloc bloc;

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
