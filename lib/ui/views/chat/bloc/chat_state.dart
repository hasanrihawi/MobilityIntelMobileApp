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
  final String userId;

  StartConversation(this.conversationId, this.userId);
}
