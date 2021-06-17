import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logging/logging.dart';
import 'complete_registration_bloc_public.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';

class CompleteRegistrationBloc
    extends Bloc<ComplateRegistrationEvent, CompleteRegistrationState> {
  CompleteRegistrationBloc() : super(RegistrationProfileInitial());
  final logger = Logger("CompleteRegistrationBloc");
  @override
  Stream<CompleteRegistrationState> mapEventToState(
      ComplateRegistrationEvent event) async* {
    if (event is SubmitProfileEvent) {
      yield RegistrationProfileLoading();

      final profile = InitialProfile(
          fullName: event.fullName,
          phoneNumber: event.phoneNumber,
          businessName: event.businessName);

      try {
        await new RestApiService().initialProfile(profile);
        yield RegistrationProfileComplated();
      } on Exception catch (ex) {
        yield RegistrationProfileError(ErrorConstants.defaultError);
        logger.severe(ex);
      }
    }
  }
}
