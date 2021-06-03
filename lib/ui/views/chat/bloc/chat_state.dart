part of 'chat_bloc.dart';

abstract class ChatState extends Equatable {
  const ChatState();

  @override
  List<Object> get props => [];
}

class ChatInitial extends ChatState {}

class GettingConversationId extends ChatState {}

class StartConversation extends ChatState {
  final String conversationId;
  StartConversation(this.conversationId);
}

class GettingUserInfo extends ChatState {}

class UserInfoArrived extends ChatState {
  final UserSocialSummary users;
  UserInfoArrived(this.users);
}
