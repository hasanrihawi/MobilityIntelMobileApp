import 'dart:async';

import 'package:MobilityIntelMobileApp/models/userBrief.dart';
import 'package:MobilityIntelMobileApp/models/userSocialSummary.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/service/networking_service.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'chatUsers_event.dart';
part 'chatUsers_state.dart';

class ChatUsersBloc extends Bloc<ChatUsersEvent, ChatUsersState> {
  ChatUsersBloc() : super(UsersBlocInitial());

  @override
  Stream<ChatUsersState> mapEventToState(
    ChatUsersEvent event,
  ) async* {
    if (event is GetChatUsers) {
      yield GettingChatUsers();
      var service = new NetworkingService();
      var users = await service.getUserFollowers();
      yield GettingChatUsers();
      yield ChatUsersArrived(users);
    } else if (event is GetUserInfo) {
      yield GettingUserInfo();
      var service = new RestApiService();
      var user = await service.getOtherUserSocialSummury(event.userId, true);
      yield GettingChatUsers();
      yield UserInfoArrived(user);
    }
  }
}
