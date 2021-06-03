class ChatMessage {
  String _conversationId;
  final String receiverid;
  final String senderMessage;
  final String receiverMessage;

  ChatMessage({
    this.receiverid,
    this.senderMessage,
    this.receiverMessage,
  });
  setConversationId(String conversationIdl) {
    _conversationId = conversationIdl;
  }

  Map<String, dynamic> toJson() => {
        'conversationId': _conversationId,
        'receiverid': receiverid,
        'senderMessage': senderMessage,
        'receiverMessage': receiverMessage,
      };
}
