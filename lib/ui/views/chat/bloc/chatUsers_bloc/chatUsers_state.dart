part of 'chatUsers_bloc.dart';

abstract class ChatUsersState extends Equatable {
  const ChatUsersState();

  @override
  List<Object> get props => [];
}

class UsersBlocInitial extends ChatUsersState {}

class GettingChatUsers extends ChatUsersState {}

class ChatUsersArrived extends ChatUsersState {
  final List<UserBrief> users;
  ChatUsersArrived(this.users);
}

class GettingUserInfo extends ChatUsersState {}

class UserInfoArrived extends ChatUsersState {
  final UserSocialSummary users;
  UserInfoArrived(this.users);
}
