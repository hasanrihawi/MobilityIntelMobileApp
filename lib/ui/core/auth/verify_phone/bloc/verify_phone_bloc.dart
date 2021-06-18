import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/verify_phone/bloc/verify_phone_event.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/verify_phone/bloc/verify_phone_state.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logging/logging.dart';

class VerifyPhoneBloc extends Bloc<VerifyPhoneEvent, VerifyPhoneState> {
  VerifyPhoneBloc() : super(VerifyPhoneInitial());
  final logger = Logger("VerifyPhoneBloc");
  @override
  Stream<VerifyPhoneState> mapEventToState(VerifyPhoneEvent event) async* {
    ///VerifyCode
    if (event is CheckCodeEvent) {
      yield VerifyPhoneLoading();

      try {
        var result = await new RestApiService().verifyPhoneNumber(event.code);

        if (result)
          yield VerifyPhoneSuccess();
        else
          yield VerifyPhoneFailed();
      } on Exception catch (ex) {
        yield VerifyPhoneError(ErrorConstants.defaultError);
        logger.severe(ex);
      }
    }

    ///Resend code
    else if (event is ReSendCodeEvent) {
      yield VerifyPhoneLoading();

      try {
        await new RestApiService().resendCode();
        yield VerifyPhoneCodeResent();
      } on Exception catch (ex) {
        yield VerifyPhoneError(ErrorConstants.defaultError);
        logger.severe(ex);
      }
    }
  }
}
