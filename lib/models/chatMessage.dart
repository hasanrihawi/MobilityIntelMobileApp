import 'package:flutter/cupertino.dart';

class ChatMessage {
  final String id;
  final String message;
  final DateTime timestamp;
  final String fromId;
  final bool selfMessage;
  final bool showTemporary;
  ChatMessage(
      {this.id,
      this.message,
      this.timestamp,
      this.fromId,
      this.selfMessage,
      this.showTemporary = false});

  Map<String, dynamic> toJson() => {
        'id': id,
        'message': message,
        'timestamp': timestamp.toString(),
        'fromId': fromId,
        'selfMessage': selfMessage,
      };
}
