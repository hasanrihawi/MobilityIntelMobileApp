import 'dart:async';

import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/brandsDaily.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:MobilityIntelMobileApp/utils/services/user_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'networking_event.dart';
part 'networking_state.dart';

class NetworkingBloc extends Bloc<NetworkingEvent, NetworkingState> {
  NetworkingBloc() : super(NetworkingInitial());

  @override
  Stream<NetworkingState> mapEventToState(
    NetworkingEvent event,
  ) async* {
    if (event is LoadScreenDataEvent) {
      yield NetworkingLoading();

      try {
        var brandsDailyList = await new RestApiService().getBrandsDaily();
        var globalPosts = await new RestApiService()
            .getGlobalPosts(SearchCriteria(take: 100, skip: 0));
        var userInfo = await UserService().getUser();
        yield NetworkingLoadingFinished(brandsDailyList, globalPosts, userInfo);
      } on Exception catch (ex) {
        yield Error(ErrorConstants.defaultError);
        return;
      }
    }
  }
}
