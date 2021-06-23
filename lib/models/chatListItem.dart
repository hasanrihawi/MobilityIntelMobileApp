import 'package:flutter/cupertino.dart';

class ChatListItem {
  final String id;
  final String lastMessage;
  final String userId;
  final String userName;
  final DateTime timestamp;
  ChatListItem({
    this.id,
    this.lastMessage,
    this.timestamp,
    this.userId,
    this.userName,
  });

  // Map<String, dynamic> toJson() => {
  //       'id': id,
  //       'lastMessage': lastMessage,
  //       'timestamp': timestamp.toString(),
  //       'fromId': fromId,
  //       'selfMessage': selfMessage,
  //     };
}
