class ChatModel {
  final String name;
  final String icon;
  bool isGroup;
  String time;
  String currentMessage;
  String status;
  bool select = false;
  String businessName;
  final String id;
  ChatModel({
    this.name,
    this.icon,
    this.isGroup,
    this.time,
    this.currentMessage,
    this.status,
    this.select = false,
    this.businessName,
    this.id,
  });
}
