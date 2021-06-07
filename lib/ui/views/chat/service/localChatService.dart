// We do call the rest store data on a remote api
// for that we need to write the rest API call at a single place and need to return the data
import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:MobilityIntelMobileApp/constants/api_path.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/brandsDaily.dart';
import 'package:MobilityIntelMobileApp/models/chatMessage.dart';
import 'package:MobilityIntelMobileApp/models/chatMessageRequest.dart';
import 'package:MobilityIntelMobileApp/models/postReportRequest.dart';
import 'package:MobilityIntelMobileApp/models/userBrief.dart';
import 'package:MobilityIntelMobileApp/models/userTopics.dart';
import 'package:MobilityIntelMobileApp/utils/services/interceptors_wrapper.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalChatService {
  Future<SharedPreferences> _prefs;
  static List<ChatMessage> messageList = <ChatMessage>[];
  static StreamController<ChatMessage> controller;
  static Stream stream;
  LocalChatService() {
    controller = StreamController.broadcast();
    // messageList = [];
    controller.stream.listen((p) {
      var isMessageExist = messageList
          .where((element) =>
              element.fromId == p.fromId &&
              (element.id == p.id || element.showTemporary == true))
          .toList();
      if (isMessageExist.length > 0) {
        if (isMessageExist[0].message != p.message) {
          messageList.removeWhere((element) => element.id == p.id);
          messageList.add(p);
          sortList();
        } else if (isMessageExist[0].showTemporary &&
            isMessageExist[0].message == p.message) {
          messageList.removeWhere((element) =>
              element.showTemporary == true && element.message == p.message);
          messageList.add(p);
          sortList();
        }
        return;
      }

      messageList.add(p);
      sortList();
      // messageList.sort((a, b) => a.timestamp.compareTo(b.timestamp));
    });
    stream = controller.stream;
  }

  void sortList() {
    messageList.sort((a, b) {
      var adate = a.timestamp;
      //  DateTime.parse(a.timestamp); //before -> var adate = a.expiry;
      var bdate = b.timestamp;
      //    DateTime.parse(b.timestamp); //before -> var bdate = b.expiry;
      return bdate.compareTo(
          adate); //to get the order other way just switch `adate & bdate`
    });
  }

  Future<void> sendMessage(ChatMessage chatMessage) async {
    controller.add(chatMessage);
  }

  Future<void> storeMessages(Stream sc) async {
    sc
        .expand((e) => e)
        .map((map) => ChatMessage(id: "3", message: "ss"))
        .pipe(controller);
  }

  void dispose() {
    controller?.close();
    controller = null;
  }
}
