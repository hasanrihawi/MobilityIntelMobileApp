part of 'chatUsers_bloc.dart';

abstract class ChatUsersEvent extends Equatable {
  const ChatUsersEvent();

  @override
  List<Object> get props => [];
}

class GetChatUsers extends ChatUsersEvent {
  GetChatUsers() : super();
}

class GetUserInfo extends ChatUsersEvent {
  final String userId;
  GetUserInfo(this.userId) : super();
}
