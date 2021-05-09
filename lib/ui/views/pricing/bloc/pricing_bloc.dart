import 'dart:async';

import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/brandsDaily.dart';
import 'package:MobilityIntelMobileApp/models/userSocialSummary.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'pricing_event.dart';
part 'pricing_state.dart';

class PricingBloc extends Bloc<PricingEvent, PricingState> {
  PricingBloc() : super(PricingInitial());
  @override
  Stream<PricingState> mapEventToState(
    PricingEvent event,
  ) async* {
    if (event is LoadScreenDataEvent) {
      yield PricingLoading();

      try {
        var brandsDailyList = await new RestApiService().getBrandsDaily();
        var globalPosts = await new RestApiService().getGlobalPosts(
            SearchCriteria(
                skip: event.skip,
                take: event.take,
                postDescription: event.keyword));
        var userSocialSummury = await RestApiService().getUserSocialSummury();
        yield PricingLoadingFinished(
            brandsDailyList, globalPosts, userSocialSummury);
      } on Exception catch (ex) {
        yield Error(ErrorConstants.defaultError);
        return;
      }
    } else if (event is LoadMoreDataEvent) {
      yield LoadMoreDataLoading();

      try {
        var globalPosts = await new RestApiService().getGlobalPosts(
            SearchCriteria(
                skip: event.skip,
                take: event.take,
                postDescription: event.keyword));
        yield LoadMoreDataFinished(globalPosts);
      } on Exception catch (ex) {
        yield Error(ErrorConstants.defaultError);
        return;
      }
    }
  }
}
