import 'dart:async';

import 'package:MobilityIntelMobileApp/models/userSocialSummary.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/service/chatService.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'chat_event.dart';
part 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  ChatBloc() : super(ChatInitial());

  @override
  Stream<ChatState> mapEventToState(
    ChatEvent event,
  ) async* {
    if (event is GetConversationId) {
      yield GettingConversationId();
      var chatService = new ChatService();
      var conversationId = await chatService.getConversationId();
      yield StartConversation(conversationId);
    } else if (event is GetUserInfo) {
      yield GettingUserInfo();
      var service = new RestApiService();
      var user = await service.getOtherUserSocialSummury(event.userId);
      yield UserInfoArrived(user);
    }
  }
}
