class ChatMessageToSend {
  String id;
  String message;
  DateTime addedDate;
  DateTime lastRetry;
  String fromId;
  bool selfMessage;
  bool showTemporary;
  bool isSent;
  bool isError;

  ChatMessageToSend(
      {this.id,
      this.message,
      this.addedDate,
      this.lastRetry,
      this.fromId,
      this.selfMessage,
      this.isSent = false,
      this.isError = false,
      this.showTemporary = false});
}
