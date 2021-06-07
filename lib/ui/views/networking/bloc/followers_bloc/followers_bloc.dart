import 'dart:async';

import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:MobilityIntelMobileApp/models/userBrief.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'followers_event.dart';
part 'followers_state.dart';

class FollowersBloc extends Bloc<FollowersEvent, FollowersState> {
  FollowersBloc() : super(FollowersInitial());

  @override
  Stream<FollowersState> mapEventToState(
    FollowersEvent event,
  ) async* {
    if (event is LoadScreenDataEvent) {
      yield Loading();

      try {
        var followers = await new RestApiService().getFollowers();
        var following = await new RestApiService().getFollowing();
        yield SecreenLoaded(followers: followers, following: following);
      } on Exception catch (ex) {
        yield Error(ErrorConstants.defaultError);
        return;
      }
    }
  }
}
