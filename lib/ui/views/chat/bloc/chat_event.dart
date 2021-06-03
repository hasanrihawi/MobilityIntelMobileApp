part of 'chat_bloc.dart';

abstract class ChatEvent extends Equatable {
  const ChatEvent();

  @override
  List<Object> get props => [];
}

class GetConversationId extends ChatEvent {
  GetConversationId() : super();
}

class GetUserInfo extends ChatEvent {
  final String userId;
  GetUserInfo(this.userId) : super();
}
