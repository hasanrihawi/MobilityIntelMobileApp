class ChatMessage {
  final String id;
  final String message;
  final DateTime timestamp;
  final String fromId;

  ChatMessage({
    this.id,
    this.message,
    this.timestamp,
    this.fromId,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'message': message,
        'timestamp': timestamp.toString(),
        'fromId': fromId,
      };
}
