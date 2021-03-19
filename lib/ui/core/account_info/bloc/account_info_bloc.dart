import 'dart:async';

import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'account_info_event.dart';
part 'account_info_state.dart';

class AccountInfoBloc extends Bloc<AccountInfoEvent, AccountInfoState> {
  Profile model = new Profile();

  AccountInfoBloc() : super(AccountInfoInitial(new Profile())) {
    LoadAccountInfoEvent event = LoadAccountInfoEvent();
    this.add(event);
  }

  @override
  Stream<AccountInfoState> mapEventToState(
    AccountInfoEvent event,
  ) async* {
    if (event is SaveAccountInfoEvent) {
      yield AccountInfoSaving(model);

      try {
        await new RestApiService().updateProfile(event.payload);
        yield AccountInfoSuccess(model);
      } on Exception catch (ex) {
        yield AccountInfoError(
            "An error has been occurred, please try again", model);
      }
    } else if (event is LoadAccountInfoEvent) {
      yield AccountInfoLoading(model);

      try {
        var profile = await new RestApiService().getProfile();
        model = profile;

        yield AccountInfoLoaded(model);
      } on Exception catch (ex) {
        yield AccountInfoError(
            "An error has been occurred, please try again", model);
      }
    }
  }
}
