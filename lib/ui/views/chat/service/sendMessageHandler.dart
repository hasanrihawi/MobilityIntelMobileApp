// We do call the rest store data on a remote api
// for that we need to write the rest API call at a single place and need to return the data
import 'dart:async';
import 'dart:developer';
import 'package:MobilityIntelMobileApp/models/chatMessageRequest.dart';
import 'package:MobilityIntelMobileApp/models/chatMessageToSend.dart';
import 'package:MobilityIntelMobileApp/utils/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'chatService.dart';

class SendMessageHandler {
  Future<SharedPreferences> _prefs = SharedPreferences.getInstance();
  static Map<String, List<ChatMessageToSend>> messageToSendList =
      new Map<String, List<ChatMessageToSend>>();

  static StreamController<ChatMessageToSend> _messageReadyToSendController;

  static Stream stream;

  void run(String userId) {
    _messageReadyToSendController = StreamController.broadcast();
    _messageReadyToSendController.stream
        .listen((p) async => _sendNewMessage(p, userId));
    stream = _messageReadyToSendController.stream;
  }

  _sendNewMessage(ChatMessageToSend p, String userId) async {
    var service = new ChatService();
    var messageToSend = new ChatMessageRequest(
        receiverid: p.fromId,
        receiverMessage: p.message,
        senderMessage: p.message);
    await service.sendMessage(messageToSend).then((value) {
      messageToSendList[userId]
          .where((element) => element.id == p.id)
          .first
          .isSent = true;
      //notifi
    }).onError((error, stackTrace) {
      messageToSendList[userId]
          .where((element) => element.id == p.id)
          .first
          .isError = true;
      //notifi
    });
  }

  Future clearMessages() async {
    SharedPreferences perf = await _prefs;
    UserService currentUser = new UserService();
    var userInfo = await currentUser.getUser();
    messageToSendList[userInfo.referenceId] = [];
  }

  void sortReadyToSendList(String userId) {
    messageToSendList[userId].sort((a, b) {
      var adate = a.addedDate;
      var bdate = b.addedDate;
      return bdate.compareTo(adate);
    });
    log("operationTest: resort the list ");
  }

  Future<void> removeMessage(
      String message, String sentToUserId, DateTime afterTime) async {
    UserService currentUser = new UserService();
    var userInfo = await currentUser.getUser();
    messageToSendList[userInfo.referenceId].remove(
        messageToSendList[userInfo.referenceId].firstWhere((element) =>
            element.message == message &&
            element.fromId == sentToUserId &&
            element.addedDate.isAfter(afterTime)));
    //notifi
  }

  Future<void> sendMessage(ChatMessageToSend chatMessage) async {
    chatMessage.id = DateTime.now().microsecond.toString();
    chatMessage.addedDate = DateTime.now();
    chatMessage.lastRetry = DateTime.now();
    chatMessage.isSent = false;
    UserService currentUser = new UserService();
    var userInfo = await currentUser.getUser();
    if (messageToSendList[userInfo.referenceId] == null) {
      messageToSendList = new Map<String, List<ChatMessageToSend>>();
      messageToSendList[userInfo.referenceId] = [];
    }

    messageToSendList[userInfo].add(chatMessage);
    sortReadyToSendList(userInfo.referenceId);

    log("operationTest: I sent the message to chat controller  " +
        chatMessage.message);
    _messageReadyToSendController.add(chatMessage);
  }

  void dispose() {
    _messageReadyToSendController?.close();
    _messageReadyToSendController = null;
    stream = null;
  }
}
