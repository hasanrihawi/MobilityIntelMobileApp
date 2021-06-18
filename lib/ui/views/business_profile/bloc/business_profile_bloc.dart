import 'dart:async';

import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:logging/logging.dart';

part 'business_profile_event.dart';
part 'business_profile_state.dart';

class BusinessProfileBloc
    extends Bloc<BusinessProfileEvent, BusinessProfileState> {
  final String businessName;
  final logger = Logger("BusinessProfileBloc");
  BusinessProfileBloc(this.businessName) : super(BusinessProfileInitial()) {
    LoadBusinessProfileEvent event = LoadBusinessProfileEvent(businessName);
    this.add(event);
  }

  @override
  Stream<BusinessProfileState> mapEventToState(
    BusinessProfileEvent event,
  ) async* {
    if (event is LoadBusinessProfileEvent) {
      yield BusinessProfileLoading();

      try {
        final model =
            await new RestApiService().getBusinessByName(event.businessName);
        if (model != null)
          yield BusinessProfileLoaded(model);
        else
          yield BusinessProfileNotFound();
      } on Exception catch (ex) {
        yield BusinessProfileError(ErrorConstants.defaultError);
        logger.severe(ex);
      }
    }
  }
}
