// We do call the rest store data on a remote api
// for that we need to write the rest API call at a single place and need to return the data
import 'dart:developer';
import 'dart:io';
import 'package:MobilityIntelMobileApp/constants/api_path.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/brandsDaily.dart';
import 'package:MobilityIntelMobileApp/models/chatMessageRequest.dart';
import 'package:MobilityIntelMobileApp/models/postReportRequest.dart';
import 'package:MobilityIntelMobileApp/models/userBrief.dart';
import 'package:MobilityIntelMobileApp/models/userTopics.dart';
import 'package:MobilityIntelMobileApp/ui/core/encryption/end2EndEncryption.dart';
import 'package:MobilityIntelMobileApp/utils/services/interceptors_wrapper.dart';
import 'package:MobilityIntelMobileApp/utils/services/user_service.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChatService {
  final _dio = Dio();
  Future<SharedPreferences> _prefs = SharedPreferences.getInstance();
  Future resetConversationId() async {
    final SharedPreferences prefs = await _prefs;
    prefs.remove("conversationId");
  }

  ChatService() {
    _dio.options.baseUrl = ApiPath.chatService_Url;
    //_dio.options.connectTimeout = 5000; //5s
    _dio.options.receiveTimeout = 3000;
    _dio.interceptors.add(AppInterceptors());
  }

  Future<String> getConversationId() async {
    final SharedPreferences prefs = await _prefs;
    UserService userService = new UserService();
    var userId = await userService.getUser();
    var localConversationId =
        prefs.getString(userId.referenceId + "conversationId");
    if (localConversationId != null) return localConversationId;
    var url = ApiPath.conversationId;
    final response = await _dio.get(url);

    String result = "";
    if (response.statusCode == HttpStatus.ok) {
      result = response.data["conversationId"];
    }
    prefs.setString(userId.referenceId + "conversationId", result);
    return result;
  }

  Future<dynamic> sendMessage(ChatMessageRequest message) async {
    final SharedPreferences prefs = await _prefs;
    UserService userService = new UserService();
    var user = await userService.getUser();
    message.setConversationId(
        prefs.getString(user.referenceId + "conversationId"));
    End2EndEncryption enc = new End2EndEncryption();

    message.senderMessage =
        await enc.encrypt(message.senderMessage, user.referenceId);
    message.receiverMessage =
        await enc.encrypt(message.receiverMessage, message.receiverid);
    var request = message.toJson();
    var rr = request.toString();
    return await _dio.post(ApiPath.conversationId, data: request);
  }
}
