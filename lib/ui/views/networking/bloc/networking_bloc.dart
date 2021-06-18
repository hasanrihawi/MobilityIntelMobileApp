import 'dart:async';

import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/brandsDaily.dart';
import 'package:MobilityIntelMobileApp/models/userSocialSummary.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:logging/logging.dart';

part 'networking_event.dart';
part 'networking_state.dart';

class NetworkingBloc extends Bloc<NetworkingEvent, NetworkingState> {
  NetworkingBloc() : super(NetworkingInitial());
  final logger = Logger("NetworkingBloc");
  @override
  Stream<NetworkingState> mapEventToState(
    NetworkingEvent event,
  ) async* {
    if (event is LoadScreenDataEvent) {
      yield NetworkingLoading();

      try {
        var brandsDailyList = await new RestApiService().getBrandsDaily();
        var globalPosts = await new RestApiService().getGlobalPosts(
            SearchCriteria(
                skip: event.skip,
                take: event.take,
                postDescription: event.keyword));
        var userSocialSummury = await RestApiService().getUserSocialSummury();
        yield NetworkingLoadingFinished(
            brandsDailyList, globalPosts, userSocialSummury);
      } on Exception catch (ex) {
        yield Error(ErrorConstants.defaultError);
        logger.severe(ex);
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
        logger.severe(ex);
        return;
      }
    }
  }
}
