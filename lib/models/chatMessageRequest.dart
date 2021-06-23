class ChatMessageRequest {
  String _conversationId;
  final String receiverid;
  String senderMessage;
  String receiverMessage;

  ChatMessageRequest({
    this.receiverid,
    this.senderMessage,
    this.receiverMessage,
  });
  setConversationId(String conversationIdl) {
    _conversationId = conversationIdl;
  }

  Map<String, dynamic> toJson() => {
        'conversationId': _conversationId.toString(),
        'receiverid': receiverid.toString(),
        'senderMessage': senderMessage.toString(),
        'receiverMessage': receiverMessage.toString(),
      };
}
