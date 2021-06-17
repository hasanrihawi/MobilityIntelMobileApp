import 'dart:async';
import 'dart:io';

import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:MobilityIntelMobileApp/utils/services/user_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:logging/logging.dart';

part 'account_info_event.dart';
part 'account_info_state.dart';

class AccountInfoBloc extends Bloc<AccountInfoEvent, AccountInfoState> {
  Profile model = new Profile();
  final logger = Logger("AccountInfoBloc");
  AccountInfoBloc() : super(AccountInfoInitial(new Profile())) {
    LoadAccountInfoEvent event = LoadAccountInfoEvent();
    this.add(event);
  }

  @override
  Stream<AccountInfoState> mapEventToState(
    AccountInfoEvent event,
  ) async* {
    ///Save profile information
    if (event is SaveAccountInfoEvent) {
      yield AccountInfoSaving(model);

      try {
        await new RestApiService().updateProfile(event.payload);
        yield AccountInfoSuccess(model);
      } on Exception catch (ex) {
        yield AccountInfoError(ErrorConstants.defaultError, model);
        logger.severe(ex);
      }
    }

    ///Upload profile image
    else if (event is UploadImageAccountInfoEvent) {
      yield AccountInfoUploading(model);

      try {
        final newModel =
            await new RestApiService().updateProfileImage(event.file);

        model.imageUrl = newModel.imageUrl;
        yield AccountInfoSuccessUpload(model.imageUrl, newModel);
      } catch (ex) {
        yield AccountInfoError(ErrorConstants.defaultError, model);
        logger.severe(ex);
      }
    }

    ///Load Profile info from backend
    else if (event is LoadAccountInfoEvent) {
      yield AccountInfoLoading(model);

      try {
        var profile = await UserService().getUser(force: true);
        model = profile;

        yield AccountInfoLoaded(model);
      } on Exception catch (ex) {
        yield AccountInfoError(ErrorConstants.defaultError, model);
        logger.severe(ex);
      }
    }
  }
}
