import 'dart:async';
import 'dart:developer';

import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/editionForReturn.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'product_details_event.dart';
part 'product_details_state.dart';

class ProductDetailsBloc
    extends Bloc<ProductDetailsEvent, ProductDetailsState> {
  final String input;

  ProductDetailsBloc(this.input) : super(ProductDetailsInitial()) {
    LoadEvent event = LoadEvent(input);
    this.add(event);
  }

  @override
  Stream<ProductDetailsState> mapEventToState(
    ProductDetailsEvent event,
  ) async* {
    if (event is LoadEvent) {
      try {
        yield ProductDetailsLoading();

        var criteria = new SearchCriteria(skip: 0, take: 1);
        criteria.referenceId = event.input;

        var result = await RestApiService().getEditions(criteria);
        var item = result.result[0];

        yield ProductDetailsLoaded(item);
      } catch (e) {
        log(e.toString());
        yield ProductDetailsError(ErrorConstants.defaultError);
      }
    }
  }
}
