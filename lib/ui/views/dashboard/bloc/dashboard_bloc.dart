import 'dart:async';

import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:MobilityIntelMobileApp/models/brandsDaily.dart';
import 'package:MobilityIntelMobileApp/models/userTopics.dart';
import 'package:MobilityIntelMobileApp/utils/services/firebase_service.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc() : super(DashboardInitial());

  @override
  Stream<DashboardState> mapEventToState(
    DashboardEvent event,
  ) async* {
    if (event is LoadScreenDataEvent) {
      yield DashboardLoading();

      try {
        var brandsDailyList = await RestApiService().getBrandsDaily();
        var userTopicsList = await RestApiService().getUserTopics();
        var headerImagesUrls = await Firebaseservice().getHeaderImagesUrls();
        Firebaseservice.registerDeviceTokenWithFCM();

        yield DashboardLoadingFinished(
            brandsDailyList, userTopicsList, headerImagesUrls);
      } on Exception catch (ex) {
        yield Error(ErrorConstants.defaultError);
        return;
      }
    }
  }
}
