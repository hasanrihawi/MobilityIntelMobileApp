// We do call the rest store data on a remote api
// for that we need to write the rest API call at a single place and need to return the data
import 'dart:async';
import 'dart:developer';
import 'package:MobilityIntelMobileApp/models/chatMessage.dart';
import 'package:MobilityIntelMobileApp/models/chatMessageToSend.dart';
import 'package:MobilityIntelMobileApp/utils/services/user_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalChatService {
  Future<SharedPreferences> _prefs = SharedPreferences.getInstance();
  static Map<String, List<ChatMessage>> messageList =
      new Map<String, List<ChatMessage>>();
  static StreamController<ChatMessage> controller;
  static Stream stream;
  void run(String userId) {
    controller = StreamController.broadcast();
    controller.stream.listen((p) => _addMessage(p, userId));
    stream = controller.stream;
  }

  _addMessage(ChatMessage p, String userId) {
    log("operationTest: I got message to local chat to store it " + p.id);
    if (messageList[userId] == null) {
      log("operationTest: make the message list of this user empty because it's null " +
          p.id);
      messageList = new Map<String, List<ChatMessage>>();
      messageList[userId] = [];
    }
    var isMessageExist = messageList[userId]
        .where((element) =>
            element.fromId == p.fromId &&
            (element.id == p.id || element.showTemporary == true))
        .toList();
    if (isMessageExist.length > 0) {
      log("operationTest: there is more than one message exist with same id or it's just added " +
          p.message);
      // if (isMessageExist[0].message != p.message) {
      //   messageList[userId].removeWhere((element) => element.id == p.id);
      //   messageList[userId].add(p);
      //   sortList(userId);
      // } else
      if (isMessageExist[0].showTemporary &&
          isMessageExist[0].message == p.message) {
        log("operationTest: remove the message that already added if the original one came " +
            p.message);
        messageList[userId].removeWhere((element) =>
            element.showTemporary == true && element.message == p.message);
        messageList[userId].add(p);
        sortList(userId);
      }
      return;
    }

    messageList[userId].add(p);
    sortList(userId);
    // messageList.sort((a, b) => a.timestamp.compareTo(b.timestamp));
  }

  Future clearMessages() async {
    SharedPreferences perf = await _prefs;
    UserService currentUser = new UserService();
    var userInfo = await currentUser.getUser();
    var messagesUser = perf.getString("messagesUser");
    messageList[userInfo.referenceId] = [];
  }

  void sortList(String userId) {
    messageList[userId].sort((a, b) {
      var adate = a.timestamp;
      //  DateTime.parse(a.timestamp); //before -> var adate = a.expiry;
      var bdate = b.timestamp;
      //    DateTime.parse(b.timestamp); //before -> var bdate = b.expiry;
      return bdate.compareTo(
          adate); //to get the order other way just switch `adate & bdate`
    });
    log("operationTest: resort the list ");
  }

  Future<void> addMessage(ChatMessage chatMessage) async {
    log("operationTest: I add message from firebase to chat controller of " +
        chatMessage.message);

    controller.add(chatMessage);
  }

  void dispose() {
    controller?.close();
    controller = null;
  }
}


  // Future<void> storeMessages(Stream sc) async {
  //   sc
  //       .expand((e) => e)
  //       .map((map) => ChatMessage(id: "3", message: "ss"))
  //       .pipe(controller);
  // }