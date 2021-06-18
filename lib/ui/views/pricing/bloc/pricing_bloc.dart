import 'dart:async';

import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/editionForReturn.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:logging/logging.dart';
part 'pricing_event.dart';
part 'pricing_state.dart';

class PricingBloc extends Bloc<PricingEvent, PricingState> {
  PricingBloc() : super(PricingInitial());
  final logger = Logger("PricingBloc");
  @override
  Stream<PricingState> mapEventToState(
    PricingEvent event,
  ) async* {
    if (event is LoadScreenDataEvent) {
      yield PricingLoading();

      try {
        var editions = await new RestApiService().getEditions(SearchCriteria(
            skip: event.skip, take: event.take, editionName: event.keyword));
        var brands = await new RestApiService().getBrands();
        var categories = await new RestApiService().getCategories();
        yield PricingLoadingFinished(editions, brands, categories);
      } on Exception catch (ex) {
        yield Error(ErrorConstants.defaultError);
        logger.severe(ex);
        return;
      }
    } else if (event is LoadMoreDataEvent) {
      yield LoadMoreDataLoading();

      try {
        var editions = await new RestApiService().getEditions(SearchCriteria(
            skip: event.skip,
            take: event.take,
            brandNames: event.selectedBrands,
            categoryNames: event.selectedCategories,
            editionName: event.keyword,
            attributeCriteria: event.attributeCriteria));
        yield LoadMoreDataFinished(editions);
      } on Exception catch (ex) {
        yield Error(ErrorConstants.defaultError);
        logger.severe(ex);
        return;
      }
    } else if (event is FilterDataEvent) {
      yield FilterDataLoading();

      try {
        var editions = await new RestApiService().getEditions(SearchCriteria(
            skip: event.skip,
            take: event.take,
            brandNames: event.selectedBrands,
            categoryNames: event.selectedCategories,
            editionName: event.keyword,
            attributeCriteria: event.attributeCriteria));
        yield FilterDataFinished(editions);
      } on Exception catch (ex) {
        yield Error(ErrorConstants.defaultError);
        logger.severe(ex);
        return;
      }
    }
  }
}
